#if LanguageModel
    public import Cardinal
    internal import IETF_RFC_8259
    internal import JSON_Schema
    public import Language_Model
    public import Ollama

    extension Ollama.Chat {
        public struct Settings: Sendable, Hashable {
            public var model: Language.Model.Name
            public var limit: Language.Model.Tokens
            public var context: Cardinal?

            public init(model: Language.Model.Name, limit: Language.Model.Tokens, context: Cardinal? = nil) {
                self.model = model
                self.limit = limit
                self.context = context
            }
        }
    }

    extension Ollama.Chat.Settings {
        public func request(_ turn: Language.Model.Turn) throws(Language.Model.Error) -> Ollama.Chat.Request {
            var messages: [Ollama.Chat.Message] = []
            var names: [String: String] = [:]
            messages.reserveCapacity(turn.entries.count + 1)
            if !turn.instructions.isEmpty { messages.append(.init(role: .system, content: turn.instructions)) }
            for entry in turn.entries {
                switch entry {
                case .person(let text):
                    messages.append(.init(role: .user, content: text))

                case .model(let text, let uses):
                    var calls: [Ollama.Tool.Call] = []
                    for use in uses {
                        names[use.id] = use.name
                        calls.append(.init(name: use.name, arguments: try Self.value(use.arguments)))
                    }
                    messages.append(.init(role: .assistant, content: text, calls: calls.isEmpty ? nil : calls))

                case .result(let result):
                    messages.append(.init(role: .tool, content: result.text, tool: names[result.id]))
                }
            }
            return Ollama.Chat.Request(
                model: model.text,
                messages: messages,
                tools: turn.tools.isEmpty ? nil : turn.tools.map(Self.tool),
                format: turn.shape.map { .schema($0.value) },
                options: .init(context: context, prediction: .tokens(limit.count))
            )
        }

        public func bound(_ turn: Language.Model.Turn) -> Language.Model.Tokens {
            let size: Int
            do throws(Language.Model.Error) {
                size = try request(turn).bytes.count
            } catch {
                size = 0
            }
            return Language.Model.Tokens(Cardinal(UInt(size))) + limit
        }

        static func value(_ arguments: String) throws(Language.Model.Error) -> IETF.RFC.`8259`.Value {
            do throws(IETF.RFC.`8259`.Error) {
                return try arguments.utf8.span.bytes { bytes throws(IETF.RFC.`8259`.Error) in
                    try IETF.RFC.`8259`.Decode.parse(bytes)
                }
            } catch {
                throw Language.Model.Error(.malformed)
            }
        }

        static func tool(_ tool: Language.Model.Tool) -> Ollama.Tool {
            let properties = tool.parameters.map {
                parameter -> (key: String, value: IETF.RFC.`8259`.Value) in
                (parameter.name, ["type": "string", "description": .string(parameter.description)])
            }
            let required = tool.parameters.filter(\.required).map {
                IETF.RFC.`8259`.Value.string($0.name)
            }
            let schema: IETF.RFC.`8259`.Value = .object(
                .init([
                    ("type", "object"),
                    ("properties", .object(.init(properties))),
                    ("required", .array(.init(required))),
                ])
            )
            return .init(name: tool.name, description: tool.description, parameters: schema)
        }
    }

    extension Ollama.Chat.Settings {
        static func piece(
            _ response: Ollama.Chat.Response,
            after uses: Int
        ) -> Language.Model.Reply {
            var named: [Language.Model.Use] = []
            for (offset, call) in (response.message?.calls ?? []).enumerated() {
                named.append(
                    .init(
                        id: call.id ?? "ollama_\(uses + offset)",
                        name: call.name,
                        arguments: String(decoding: IETF.RFC.`8259`.Encode.encode(call.arguments), as: UTF8.self)
                    )
                )
            }
            return Language.Model.Reply(
                text: response.message?.content ?? "",
                uses: named,
                tokens: response.done ? tokens(response.usage) : nil
            )
        }

        static func tokens(_ usage: Ollama.Usage) -> Language.Model.Tokens? {
            guard usage.prompt.tokens != nil || usage.answer.tokens != nil else { return nil }
            return Language.Model.Tokens(usage.prompt.tokens ?? .zero) + Language.Model.Tokens(usage.answer.tokens ?? .zero)
        }

        public func reply(_ response: Ollama.Chat.Response) throws(Language.Model.Error) -> Language.Model.Reply {
            let reply = Self.piece(response, after: 0)
            guard response.done, response.message != nil else {
                throw Language.Model.Error(.malformed, tokens: reply.tokens)
            }
            return reply
        }

        static func failure(_ failure: Ollama.Failure, tokens: Language.Model.Tokens? = nil) -> Language.Model.Error {
            switch failure {
            case .refused(let error?, let status):
                Language.Model.Error(.rejected("\(status.code): \(error.message)"), tokens: tokens)

            case .refused(nil, let status):
                Language.Model.Error(.rejected("\(status.code)"), tokens: tokens)

            case .failed(let error):
                Language.Model.Error(.rejected(error.message), tokens: tokens)

            case .unreachable:
                Language.Model.Error(Task.isCancelled ? .cancelled : .unreachable, tokens: tokens)

            case .truncated, .unreadable:
                Language.Model.Error(Task.isCancelled ? .cancelled : .malformed, tokens: tokens)
            }
        }
    }

    extension Ollama.Chat.Settings {
        public func model(over chat: Ollama.Chat) -> Language.Model {
            Language.Model(
                { input throws(Language.Model.Error) in
                    let request = try request(input.turn)
                    let response: Ollama.Chat.Response
                    do throws(Ollama.Failure) {
                        response = try await chat.create(request)
                    } catch {
                        throw Self.failure(error)
                    }
                    return try reply(response)
                },
                stream: { input in pieces(input.turn, over: chat) },
                availabilities: { _ in .fixed(.available) }
            )
        }

        public func pieces(
            _ turn: Language.Model.Turn,
            over chat: Ollama.Chat
        ) -> Language.Model.Pieces {
            Language.Model.Pieces {
                var reader: Ollama.Chat.Settings.Reader?
                return { () async throws(Language.Model.Error) -> Language.Model.Reply? in
                    if reader == nil {
                        let request = try request(turn)
                        do throws(Ollama.Failure) {
                            reader = .init(try await chat.stream(request))
                        } catch {
                            throw Self.failure(error)
                        }
                    }
                    return try await reader?.next()
                }
            }
        }
    }
#endif
