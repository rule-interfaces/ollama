#if LanguageModel
    import Byte
    import HTTP
    import HTTP_Router_Stream
    import IETF_RFC_8259
    import JSON
    import Language_Model
    import Language_Model_Test_Support
    import Ollama
    import Ollama_Language_Model
    import Ollama_Test_Support
    import Testing

    @Suite
    struct `Ollama.Settings Tests` {}

    extension `Ollama.Settings Tests` {
        static let settings = Ollama.Settings(model: "llama3.2", limit: 100, context: 4096)

        static let turn = Language.Model.Turn(
            instructions: "Be brief.",
            entries: [.person("what is the weather in tokyo?")],
            tools: [
                .init(
                    name: "get_weather",
                    description: "Get the weather",
                    parameters: [.init(name: "city", description: "The city")]
                )
            ]
        )

        static func responses() -> [Ollama.ChatResponse] {
            let call = Ollama.ToolCall(function: .init(name: "get_weather", arguments: ["city": "Tokyo"]))
            return [
                .init(model: "llama3.2", message: .init(role: "assistant", content: "Let "), done: false),
                .init(model: "llama3.2", message: .init(role: "assistant", content: "me look.", toolCalls: [call]), done: false),
                .init(model: "llama3.2", message: .init(role: "assistant", content: "", toolCalls: [call]), done: false),
                .init(
                    model: "llama3.2",
                    message: .init(role: "assistant", content: ""),
                    done: true,
                    doneReason: "stop",
                    promptEvalCount: 30,
                    evalCount: 12
                ),
            ]
        }

        static let whole = Language.Model.Reply(
            text: "Let me look.",
            uses: [
                .init(id: "ollama_0", name: "get_weather", arguments: #"{"city":"Tokyo"}"#),
                .init(id: "ollama_1", name: "get_weather", arguments: #"{"city":"Tokyo"}"#),
            ],
            tokens: 42
        )

        static func stream(
            _ events: [Ollama.ChatStreamEvent],
            failing failure: Ollama.Failure? = nil
        ) -> HTTP.Stream<Ollama.ChatStreamEvent, Ollama.Failure> {
            HTTP.Stream {
                var rest = events[...]
                return .init { () async throws(Ollama.Failure) -> Ollama.ChatStreamEvent? in
                    if let event = rest.popFirst() { return event }
                    if let failure { throw failure }
                    return nil
                }
            }
        }

        static func api(
            _ create: @escaping @Sendable (Bool) throws(Ollama.Failure) -> Ollama.ChatResponse,
            streaming events: @escaping @Sendable (Bool) throws(Ollama.Failure) -> HTTP.Stream<Ollama.ChatStreamEvent, Ollama.Failure>
        ) -> Ollama.API {
            var api = Ollama.API.answering()
            api.api.chat = Ollama.API.Api.Chat(
                createStream: { input throws(Ollama.Failure) in try events(input.request.messages.last?.role == .tool) },
                create: { input throws(Ollama.Failure) in try create(input.request.messages.last?.role == .tool) }
            )
            return api
        }

        static func events(_ lines: [String]) throws -> [Ollama.ChatStreamEvent] {
            try lines.map { try Ollama.ChatStreamEvent.coder.parse([Byte](utf8: $0).span) }
        }

        static func model() throws -> Language.Model {
            var response = responses()[3]
            response.message = .init(
                role: "assistant",
                content: "Let me look.",
                toolCalls: responses().flatMap { $0.message?.toolCalls ?? [] }
            )
            let lines = try events(responses().map(line))
            let whole = response
            return settings.model(over: api({ _ throws(Ollama.Failure) in whole }, streaming: { _ in stream(lines) }))
        }

        static func line(_ response: Ollama.ChatResponse) throws -> String {
            var bytes: [UInt8] = []
            try Ollama.ChatResponse.coder.serialize(response, into: &bytes)
            return String(decoding: bytes, as: UTF8.self)
        }

        @Test
        func `a turn is a chat request with its tools, its earlier uses and their results`() throws {
            var turn = Self.turn
            turn.entries += [
                .model("", uses: [.init(id: "ollama_0", name: "get_weather", arguments: #"{"city":"Tokyo"}"#)]),
                .result(.init(id: "ollama_0", text: "11 degrees")),
            ]
            let request = try Self.settings.request(turn)

            #expect(request.messages.map(\.role) == [.system, .user, .assistant, .tool])
            #expect(request.messages[2].toolCalls?.first?.function?.arguments == ["city": "Tokyo"])
            #expect(request.messages[3].toolName == "get_weather")
            #expect(request.tools?.first?.function.name == "get_weather")
            #expect(request.options?.numPredict == 100)
            #expect(request.options?.numCtx == 4096)
        }

        @Test
        func `arguments that are no JSON are refused as malformed`() {
            var turn = Self.turn
            turn.entries.append(.model("", uses: [.init(id: "1", name: "get_weather", arguments: "{")]))

            #expect(throws: Language.Model.Error(.malformed)) { _ = try Self.settings.request(turn) }
        }

        @Test
        func `the model holds Language.Model's laws, and both forms give the same reply`() async throws {
            let model = try Self.model()

            #expect(await Language.Model.Laws.agreement(model, Self.turn))
            #expect(await Language.Model.Laws.tokens(model, Self.turn))
            #expect(await Language.Model.Laws.end(model, Self.turn))
            #expect(try await model(Self.turn) == Self.whole)
            #expect(try await model.stream(Self.turn).reply() == Self.whole)
        }

        @Test
        func `the loop with tools performs a use and gives the answer, in both forms`() async throws {
            let first =
                #"{"model":"m","message":{"role":"assistant","content":"","tool_calls":[{"function":{"name":"get_weather","arguments":{"city":"Tokyo"}}}]},"done":true,"prompt_eval_count":5,"eval_count":2}"#
            let second = #"{"model":"m","message":{"role":"assistant","content":"Warm."},"done":true,"prompt_eval_count":8,"eval_count":1}"#
            let answers = [
                try Ollama.ChatResponse.coder.parse([Byte](utf8: first).span),
                try Ollama.ChatResponse.coder.parse([Byte](utf8: second).span),
            ]
            let parts = [try Self.events([first]), try Self.events([second])]
            let model = Self.settings.model(
                over: Self.api(
                    { after throws(Ollama.Failure) in answers[after ? 1 : 0] },
                    streaming: { after in Self.stream(parts[after ? 1 : 0]) }
                )
            )

            let finished = try await model.answer(Self.turn, rounds: 3, uses: 1) { _ in "warm" }
            let streamed = try await model.answer(
                Self.turn,
                rounds: 3,
                uses: 1,
                read: { _ in },
                perform: { _ in "warm" }
            )

            #expect(finished == Language.Model.Reply(text: "Warm.", tokens: 16))
            #expect(streamed == finished)
        }

        @Test
        func `a model that fails in the middle of a stream is rejected, with its laws`() async throws {
            let events = try Self.events([#"{"model":"m","message":{"role":"assistant","content":"Ye"},"done":false}"#])
            let failed = Ollama.Failure.failed(.init(message: "an error was encountered while running the model"))
            let model = Self.settings.model(
                over: Self.api(
                    { _ throws(Ollama.Failure) in throw .unreachable },
                    streaming: { _ in Self.stream(events, failing: failed) }
                )
            )

            await #expect(throws: Language.Model.Error(.rejected("an error was encountered while running the model"))) {
                _ = try await model.stream(Self.turn).reply()
            }
            #expect(await Language.Model.Laws.end(model, Self.turn))
            await #expect(throws: Language.Model.Error(.unreachable)) { _ = try await model(Self.turn) }
        }
    }
#endif
