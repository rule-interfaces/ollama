import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_8259
import IETF_RFC_9110
import JSON
import Ollama
import Ollama_Test_Support
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
    import Synchronization
#endif

@Suite
struct `Ollama.API Tests` {}

extension `Ollama.API Tests` {
    static func check(
        _ call: Ollama.API.Call,
        method: HTTP.Method,
        path: String,
        body expected: String?
    ) throws {
        let printed = try Ollama.API.router.request(for: call)
        #expect(printed.method == method)
        #expect(printed.target.reference == path)
        if let expected {
            #expect(try canonical(value(content(printed))) == canonical(value(expected)))
        } else {
            #expect(content(printed).isEmpty)
        }
        #expect(try Ollama.API.router.call(for: printed) == call)
        #expect(try Ollama.API.Laws.reads(call))
    }

    static func streamed(_ json: String, _ stream: Bool = true) throws -> String {
        var object = try #require(try value(json).object).map { (key: $0.key, value: $0.value) }
        object.removeAll { $0.key == "stream" }
        object.append((key: "stream", value: .init(booleanLiteral: stream)))
        return String(decoding: IETF.RFC.`8259`.Encode.encode(.object(.init(object))), as: UTF8.self)
    }

    static func back<Document: JSON.Coded & Equatable>(_: Document.Type, _ text: String) throws {
        let first: Document = try decode(text)
        #expect(try decode(encoded(first)) == first)
    }

    @Test
    func `chat and generate, whole, are POST with the documentation's requests`() throws {
        for text in [Reference.chatWhole, Reference.history, Reference.structured, Reference.toolResult] {
            try Self.check(.api(.chat(.create(decode(text)))), method: .post, path: "/api/chat", body: Self.streamed(text, false))
        }
        try Self.check(
            .api(.generate(.create(decode(Reference.thinking)))),
            method: .post,
            path: "/api/generate",
            body: Self.streamed(Reference.thinking, false)
        )
    }

    @Test
    func `the whole call sends stream false, whatever the server does unless told`() throws {
        let printed = try Ollama.API.router.request(for: .api(.generate(.create(decode(Reference.generate)))))
        #expect(try canonical(value(content(printed))) == canonical(value(Self.streamed(Reference.generate, false))))
    }

    @Test
    func `embed is POST /api/embed, with one text or a list`() throws {
        for text in [Reference.embed, Reference.embedMany] {
            try Self.check(.api(.embedValue(.create(decode(text)))), method: .post, path: "/api/embed", body: text)
        }
    }

    @Test
    func `the model calls print the documentation's methods and paths`() throws {
        try Self.check(.api(.tags(.get())), method: .get, path: "/api/tags", body: nil)
        try Self.check(.api(.show(.create(decode(Reference.show)))), method: .post, path: "/api/show", body: Reference.show)
        try Self.check(
            .api(.delete(.delete(decode(Reference.removal)))),
            method: .delete,
            path: "/api/delete",
            body: Reference.removal
        )
    }

    @Test
    func `web search goes to ollama.com`() throws {
        let printed = try Ollama.API.router.request(for: .api(.webSearch(.create(decode(Reference.searching)))))
        #expect(printed.target.reference == "https://ollama.com/api/web_search")
    }

    @Test
    func `the documentation's answers are read, written and read again alike`() throws {
        try Self.back(Ollama.ChatResponse.self, Reference.chatAnswer)
        for line in Reference.chatStreamed + Reference.toolStreamed { try Self.back(Ollama.ChatStreamEvent.self, line) }
        try Self.back(Ollama.GenerateResponse.self, Reference.generateAnswer)
        for line in Reference.generateStreamed { try Self.back(Ollama.GenerateStreamEvent.self, line) }
        try Self.back(Ollama.EmbedResponse.self, Reference.embedAnswer)
        try Self.back(Ollama.ListResponse.self, Reference.list)
        try Self.back(Ollama.ShowResponse.self, Reference.information)
        for line in Reference.pullStreamed { try Self.back(Ollama.StatusEvent.self, line) }
    }

    @Test
    func `the values of the documentation's answers are kept`() throws {
        let answer: Ollama.ChatResponse = try decode(Reference.chatAnswer)
        #expect(answer.message?.content == "Hello! How are you today?")
        #expect(answer.totalDuration == 5_191_566_416)
        #expect(answer.evalCount == 298)
        let list: Ollama.ListResponse = try decode(Reference.list)
        #expect(list.models?.first?.size == 4_683_075_271)
        #expect(list.models?.first?.details?.family == "qwen2")
        let information: Ollama.ShowResponse = try decode(Reference.information)
        #expect(information.capabilities == ["completion", "vision"])
        #expect(information.thinking?.values.count == 3)
        #expect(information.modelInfo?["llama.context_length"] == 8192)
    }

    @Test
    func `fields that the description leaves out are kept`() throws {
        let history: Ollama.API.Api.Chat.Request.Create = try decode(Reference.toolResult)
        #expect(history.messages.first?.thinking == "I need the weather.")
        #expect(history.messages.first?.toolCalls?.first?.id == "call_1")
        #expect(history.messages.last?.toolName == "get_weather")
        let information: Ollama.ShowResponse = try decode(Reference.modelfile)
        #expect(information.modelfile == "FROM llava:latest")
    }

    @Test
    func `options keep a stop text and the fields the list does not name`() throws {
        let options: Ollama.ModelOptions = try decode(#"{"stop":"\n","repeat_penalty":1.2,"num_ctx":1024}"#)
        #expect(options.stop == .text("\n"))
        #expect(options.numCtx == 1024)
        #expect(options.additional["repeat_penalty"] == 1.2)
        #expect(try decode(encoded(options)) == options)
    }
}

#if HTTPClient
    extension `Ollama.API Tests` {
        static func network() throws -> HTTP.Client {
            let api = Ollama.API.answering(
                chat: try decode(Reference.chatAnswer),
                generate: try decode(Reference.generateAnswer),
                embed: try decode(Reference.embedAnswer),
                models: try decode(Reference.list),
                information: try decode(Reference.information),
                chatEvents: try Reference.toolStreamed.map(decode),
                generateEvents: try Reference.generateStreamed.map(decode),
                statuses: try Reference.pullStreamed.map(decode)
            )
            return HTTP.Client.answered(by: Ollama.API.served(api))
        }

        @Test
        func `the calls of a fake are served over HTTP and read back`() async throws {
            let ollama = Ollama.API(over: try Self.network())
            let chat: Ollama.API.Api.Chat.Request.Create = try decode(Reference.chatWhole)
            let generate: Ollama.API.Api.Generate.Request.Create = try decode(Reference.thinking)

            #expect(try await ollama.api.chat.create(chat) == decode(Reference.chatAnswer))
            #expect(try await collect(ollama.api.chat.createStream(chat)).count == 2)
            #expect(try await ollama.api.generate.create(generate) == decode(Reference.generateAnswer))
            #expect(try await collect(ollama.api.generate.createStream(generate)).map(\.response) == [" Yes", ".", ""])
            #expect(try await ollama.api.tags.get() == decode(Reference.list))
            #expect(try await ollama.api.show.create(.init(model: "llava")) == decode(Reference.information))
            let pulled = try await collect(ollama.api.pull.createStream(.init(model: "llama3.2")))
            #expect(pulled.map(\.status).last == "success")
            try await ollama.api.delete.delete(.init(model: "llama3:13b"))
        }

        @Test
        func `a streamed call sends stream true`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Ollama.API.served(.answering(chatEvents: try Reference.toolStreamed.map(decode)))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            _ = try await collect(Ollama.API(over: network).api.chat.createStream(try decode(Reference.chatWhole)))
            let sent = try #require(asked.withLock { $0.last })
            #expect(try canonical(value(content(sent))) == canonical(value(Self.streamed(Reference.chatWhole, true))))
        }

        @Test
        func `an error in a stream is read in both of the documentation's forms`() async throws {
            for (body, message) in [
                (#"{"error":"the model failed to generate a response"}"#, "the model failed to generate a response"),
                (#"{"error":{"message":"cloud disabled","type":"permission_error"}}"#, "cloud disabled"),
            ] {
                let network = client([[Byte](utf8: body + "\n")])
                let parts = try await Ollama.API(over: network).api.generate.createStream(.init(model: "gemma4"))

                await #expect(throws: Ollama.Failure.failed(.init(message: message))) { _ = try await collect(parts) }
            }
        }

        @Test
        func `a stream that stops before it is done is truncated`() async throws {
            let network = client([body(Array(Reference.pullStreamed.dropLast()))])
            let parts = try await Ollama.API(over: network).api.pull.createStream(.init(model: "llama3.2"))

            await #expect(throws: Ollama.Failure.truncated) { _ = try await collect(parts) }
        }

        @Test
        func `a model that is not there is refused with Ollama's words`() async throws {
            let failure = Ollama.Failure.refused(.init(message: "model 'nowhere' not found"), .notFound)
            let ollama = Ollama.API(over: HTTP.Client.answered(by: Ollama.API.served(.failing(failure))))
            let chat: Ollama.API.Api.Chat.Request.Create = try decode(Reference.chatWhole)

            await #expect(throws: failure) { _ = try await ollama.api.chat.create(chat) }
            await #expect(throws: failure) { _ = try await ollama.api.show.create(.init(model: "nowhere")) }
            await #expect(throws: failure) { try await ollama.api.delete.delete(.init(model: "nowhere")) }
        }

        @Test
        func `a streamed call to a model that is not there throws Ollama's words`() async throws {
            let network = client(status: .notFound, [[Byte](utf8: #"{"error":"model 'nowhere' not found"}"#)])

            await #expect(throws: Ollama.Failure.refused(.init(message: "model 'nowhere' not found"), .notFound)) {
                _ = try await Ollama.API(over: network).api.chat.createStream(.init(model: "nowhere", messages: []))
            }
        }

        @Test
        func `a server that is not running is unreachable`() async throws {
            let network = HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable })

            await #expect(throws: Ollama.Failure.unreachable) { _ = try await Ollama.API(over: network).api.tags.get() }
            await #expect(throws: Ollama.Failure.unreachable) {
                _ = try await Ollama.API(over: network).api.generate.createStream(.init(model: "gemma4"))
            }
        }
    }
#endif
