#if LanguageModel
    public import Cardinal
    internal import IETF_RFC_8259
    internal import JSON
    internal import JSON_Schema
    public import Language_Model
    public import Ollama

    extension Ollama {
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

    extension Ollama.Settings {
        public func request(
            _ turn: Language.Model.Turn
        ) throws(Language.Model.Error) -> Ollama.API.Api.Chat.Request.Create {
            var messages: [Ollama.ChatMessage] = []
            var names: [String: String] = [:]
            messages.reserveCapacity(turn.entries.count + 1)
            if !turn.instructions.isEmpty { messages.append(.init(role: .system, content: turn.instructions)) }
            for entry in turn.entries {
                switch entry {
                case .person(let text):
                    messages.append(.init(role: .user, content: text))

                case .model(let text, let uses):
                    var calls: [Ollama.ToolCall] = []
                    for use in uses {
                        names[use.id] = use.name
                        calls.append(.init(function: .init(name: use.name, arguments: try Self.value(use.arguments)), id: use.id))
                    }
                    messages.append(.init(role: .assistant, content: text, toolCalls: calls.isEmpty ? nil : calls))

                case .result(let result):
                    messages.append(.init(role: .tool, content: result.text, toolName: names[result.id]))
                }
            }
            return Ollama.API.Api.Chat.Request.Create(
                model: model.text,
                messages: messages,
                tools: turn.tools.isEmpty ? nil : turn.tools.map(Self.tool),
                format: turn.shape.map { .object(JSON($0.value)) },
                options: .init(
                    numCtx: context.map { Int64(Int(clamping: $0)) },
                    numPredict: Int64(Int(clamping: limit.count))
                )
            )
        }

        public func bound(_ turn: Language.Model.Turn) -> Language.Model.Tokens {
            var bytes: [UInt8] = []
            do {
                try Ollama.API.Api.Chat.Request.Create.coder.serialize(try request(turn), into: &bytes)
            } catch {
                bytes = []
            }
            let size = bytes.count
            return Language.Model.Tokens(Cardinal(UInt(size))) + limit
        }

        static func value(_ arguments: String) throws(Language.Model.Error) -> JSON {
            do throws(IETF.RFC.`8259`.Error) {
                return JSON(
                    try arguments.utf8.span.bytes { bytes throws(IETF.RFC.`8259`.Error) in
                        try IETF.RFC.`8259`.Decode.parse(bytes)
                    }
                )
            } catch {
                throw Language.Model.Error(.malformed)
            }
        }

        static func tool(_ tool: Language.Model.Tool) -> Ollama.ToolDefinition {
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
            return .init(
                function: .init(name: tool.name, parameters: JSON(schema), description: tool.description)
            )
        }
    }

    extension Ollama.Settings {
        static func piece(
            _ response: Ollama.ChatResponse,
            after uses: Int
        ) -> Language.Model.Reply {
            piece(
                text: response.message?.content,
                calls: response.message?.toolCalls,
                after: uses,
                tokens: response.done == true ? tokens(response.promptEvalCount, response.evalCount) : nil
            )
        }

        static func piece(
            _ event: Ollama.ChatStreamEvent,
            after uses: Int
        ) -> Language.Model.Reply {
            piece(
                text: event.message?.content,
                calls: event.message?.toolCalls,
                after: uses,
                tokens: event.done == true ? tokens(event.promptEvalCount, event.evalCount) : nil
            )
        }

        private static func piece(
            text: String?,
            calls: [Ollama.ToolCall]?,
            after uses: Int,
            tokens: Language.Model.Tokens?
        ) -> Language.Model.Reply {
            var named: [Language.Model.Use] = []
            for (offset, call) in (calls ?? []).enumerated() {
                let arguments = call.function?.arguments?.value ?? .object(.init())
                named.append(
                    .init(
                        id: call.id ?? "ollama_\(uses + offset)",
                        name: call.function?.name ?? "",
                        arguments: String(decoding: IETF.RFC.`8259`.Encode.encode(arguments), as: UTF8.self)
                    )
                )
            }
            return Language.Model.Reply(text: text ?? "", uses: named, tokens: tokens)
        }

        static func tokens(_ prompt: Int64?, _ generated: Int64?) -> Language.Model.Tokens? {
            guard prompt != nil || generated != nil else { return nil }
            return count(prompt) + count(generated)
        }
        private static func count(_ tokens: Int64?) -> Language.Model.Tokens {
            Language.Model.Tokens(Cardinal(UInt(clamping: tokens ?? 0)))
        }

        public func reply(_ response: Ollama.ChatResponse) throws(Language.Model.Error) -> Language.Model.Reply {
            let reply = Self.piece(response, after: 0)
            guard response.done == true, response.message != nil else {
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

    extension Ollama.Settings {
        public func model(over api: Ollama.API) -> Language.Model {
            Language.Model(
                { input throws(Language.Model.Error) in
                    let request = try request(input.turn)
                    let response: Ollama.ChatResponse
                    do throws(Ollama.Failure) {
                        response = try await api.api.chat.create(request)
                    } catch {
                        throw Self.failure(error)
                    }
                    return try reply(response)
                },
                stream: { input in pieces(input.turn, over: api) },
                availabilities: { _ in .fixed(.available) }
            )
        }

        public func pieces(
            _ turn: Language.Model.Turn,
            over api: Ollama.API
        ) -> Language.Model.Pieces {
            Language.Model.Pieces {
                var reader: Ollama.Settings.Reader?
                return { () async throws(Language.Model.Error) -> Language.Model.Reply? in
                    if reader == nil {
                        let request = try request(turn)
                        do throws(Ollama.Failure) {
                            reader = .init(try await api.api.chat.createStream(request))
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
