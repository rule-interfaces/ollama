#if LanguageModel
    import Byte
    import IETF_RFC_8259
    import Language_Model
    import Language_Model_Test_Support
    import Ollama
    import Ollama_Language_Model
    import Testing

    @Suite
    struct `Ollama.Chat.Settings Tests` {}

    extension `Ollama.Chat.Settings Tests` {
        static let settings = Ollama.Chat.Settings(model: "llama3.2", limit: 100, context: 4096)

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

        static func responses() -> [Ollama.Chat.Response] {
            let call = Ollama.Tool.Call(name: "get_weather", arguments: ["city": "Tokyo"])
            return [
                .init(model: "llama3.2", message: .init(role: .assistant, content: "Let "), done: false),
                .init(model: "llama3.2", message: .init(role: .assistant, content: "me look.", calls: [call]), done: false),
                .init(model: "llama3.2", message: .init(role: .assistant, content: "", calls: [call]), done: false),
                .init(
                    model: "llama3.2",
                    message: .init(role: .assistant, content: ""),
                    done: true,
                    reason: .stop,
                    usage: .init(prompt: .init(tokens: 30), answer: .init(tokens: 12))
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

        static func chat(lines: [String], whole: Ollama.Chat.Response? = nil) -> Ollama.Chat {
            let bytes = [Byte](utf8: lines.map { $0 + "\n" }.joined())
            return Ollama.Chat(
                stream: { _ throws(Ollama.Failure) in
                    Ollama.Chunks(
                        AsyncStream<[Byte]> { continuation in
                            for byte in bytes { continuation.yield([byte]) }
                            continuation.finish()
                        }
                    )
                },
                create: { _ throws(Ollama.Failure) in
                    guard let whole else { throw .unreachable }
                    return whole
                }
            )
        }

        static func model() -> Language.Model {
            var response = responses()[3]
            response.message = .init(
                role: .assistant,
                content: "Let me look.",
                calls: responses().flatMap { $0.message?.calls ?? [] }
            )
            let lines = responses().map { String(decoding: $0.bytes, as: UTF8.self) }
            return settings.model(over: chat(lines: lines, whole: response))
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
            #expect(request.messages[2].calls?.first?.arguments == ["city": "Tokyo"])
            #expect(request.messages[3].tool == "get_weather")
            #expect(request.tools?.first?.name == "get_weather")
            #expect(request.options?.prediction == .tokens(100))
            #expect(request.options?.context == 4096)
        }

        @Test
        func `arguments that are no JSON are refused as malformed`() {
            var turn = Self.turn
            turn.entries.append(.model("", uses: [.init(id: "1", name: "get_weather", arguments: "{")]))

            #expect(throws: Language.Model.Error(.malformed)) { _ = try Self.settings.request(turn) }
        }

        @Test
        func `the model holds Language.Model's laws, and both forms give the same reply`() async throws {
            let model = Self.model()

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
                try Ollama.Chat.Response(bytes: Array(first.utf8)),
                try Ollama.Chat.Response(bytes: Array(second.utf8)),
            ]
            let chat = Ollama.Chat(
                stream: { input throws(Ollama.Failure) in
                    Ollama.Chunks([answers[input.request.messages.last?.role == .tool ? 1 : 0]])
                },
                create: { input throws(Ollama.Failure) in
                    answers[input.request.messages.last?.role == .tool ? 1 : 0]
                }
            )
            let model = Self.settings.model(over: chat)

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
            let lines = [
                #"{"model":"m","message":{"role":"assistant","content":"Ye"},"done":false}"#,
                #"{"error":"an error was encountered while running the model"}"#,
            ]
            let model = Self.settings.model(over: Self.chat(lines: lines))

            await #expect(throws: Language.Model.Error(.rejected("an error was encountered while running the model"))) {
                _ = try await model.stream(Self.turn).reply()
            }
            #expect(await Language.Model.Laws.end(model, Self.turn))
            await #expect(throws: Language.Model.Error(.unreachable)) { _ = try await model(Self.turn) }
        }
    }
#endif
