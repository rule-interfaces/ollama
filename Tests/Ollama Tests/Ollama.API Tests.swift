import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_8259
import IETF_RFC_9110
import Ollama
import Ollama_Test_Support
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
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

    static func streamed(_ json: String) throws -> String {
        var object = try #require(try value(json).object).map { (key: $0.key, value: $0.value) }
        object.removeAll { $0.key == "stream" }
        object.append((key: "stream", value: true))
        return String(decoding: IETF.RFC.`8259`.Encode.encode(.object(.init(object))), as: UTF8.self)
    }

    static func back<Document: Ollama.Document & Equatable>(_: Document.Type, _ text: String) throws {
        let first: Document = try decode(text)
        #expect(try Document(bytes: first.bytes) == first)
    }

    @Test
    func `chat, whole and streamed, is POST /api/chat with the documentation's requests`() throws {
        for text in [Reference.chatWhole, Reference.history, Reference.structured] {
            try Self.check(.chat(.create(decode(text))), method: .post, path: "/api/chat", body: text)
        }
        for text in [Reference.chatStreaming, Reference.toolStreaming] {
            try Self.check(.chat(.stream(decode(text))), method: .post, path: "/api/chat", body: Self.streamed(text))
        }
    }

    @Test
    func `generate, whole and streamed, is POST /api/generate with the documentation's requests`() throws {
        try Self.check(
            .generate(.create(decode(Reference.thinking))),
            method: .post,
            path: "/api/generate",
            body: Reference.thinking
        )
        try Self.check(
            .generate(.stream(decode(Reference.generate))),
            method: .post,
            path: "/api/generate",
            body: Self.streamed(Reference.generate)
        )
    }

    @Test
    func `embed is POST /api/embed, and one text is read as a list of one`() throws {
        let one: Ollama.Embed.Request = try decode(Reference.embed)
        #expect(one.input == ["Why is the sky blue?"])
        try Self.check(
            .embed(.create(one)),
            method: .post,
            path: "/api/embed",
            body: #"{"model":"all-minilm","input":["Why is the sky blue?"]}"#
        )
        try Self.check(
            .embed(.create(decode(Reference.embedMany))),
            method: .post,
            path: "/api/embed",
            body: Reference.embedMany
        )
    }

    @Test
    func `the model calls print the documentation's methods and paths`() throws {
        try Self.check(.models(.list()), method: .get, path: "/api/tags", body: nil)
        try Self.check(.models(.show(decode(Reference.show))), method: .post, path: "/api/show", body: Reference.show)
        try Self.check(
            .models(.pull(decode(Reference.pull))),
            method: .post,
            path: "/api/pull",
            body: Self.streamed(Reference.pull)
        )
        try Self.check(
            .models(.remove(decode(Reference.removal))),
            method: .delete,
            path: "/api/delete",
            body: Reference.removal
        )
    }

    @Test
    func `the documentation's answers are read, written and read again alike`() throws {
        try Self.back(Ollama.Chat.Response.self, Reference.chatAnswer)
        for line in Reference.chatStreamed + Reference.toolStreamed { try Self.back(Ollama.Chat.Response.self, line) }
        try Self.back(Ollama.Generate.Response.self, Reference.generateAnswer)
        for line in Reference.generateStreamed { try Self.back(Ollama.Generate.Response.self, line) }
        try Self.back(Ollama.Embed.Response.self, Reference.embedAnswer)
        try Self.back(Ollama.Model.List.self, Reference.list)
        try Self.back(Ollama.Model.Information.self, Reference.information)
        for line in Reference.pullStreamed { try Self.back(Ollama.Model.Pull.Status.self, line) }
    }

    @Test
    func `the values of the documentation's answers are kept`() throws {
        let answer: Ollama.Chat.Response = try decode(Reference.chatAnswer)
        #expect(answer.message?.content == "Hello! How are you today?")
        #expect(answer.usage.total == .nanoseconds(5_191_566_416))
        #expect(answer.usage.answer.tokens == 298)
        let list: Ollama.Model.List = try decode(Reference.list)
        #expect(list.models.first?.size == 4_683_075_271)
        #expect(list.models.first?.details?.family == "qwen2")
        let information: Ollama.Model.Information = try decode(Reference.information)
        #expect(information.capabilities == ["completion", "vision"])
        #expect(information.thinking?.values == [.disabled, .level("low"), .level("high")])
        #expect(information.information?.object?["llama.context_length"]?.number?.int == 8192)
    }

    @Test
    func `options keep a stop text and the fields the list does not name`() throws {
        let options: Ollama.Options = try decode(#"{"stop":"\n","repeat_penalty":1.2,"num_ctx":1024}"#)
        #expect(options.stop == ["\n"])
        #expect(options.context == 1024)
        #expect(options.others["repeat_penalty"]?.number?.double == 1.2)
        #expect(try Ollama.Options(bytes: options.bytes) == options)
    }

    @Test
    func `an error is read in both of the documentation's forms`() throws {
        let plain: Ollama.Error = try decode(#"{"error":"the model failed to generate a response"}"#)
        #expect(plain.message == "the model failed to generate a response")
        let structured: Ollama.Error = try decode(#"{"error":{"message":"cloud disabled","type":"permission_error"}}"#)
        #expect(structured.message == "cloud disabled")
    }
}

extension `Ollama.API Tests` {
    static func api() throws -> Ollama.API {
        Ollama.API.answering(
            chat: try Reference.toolStreamed.map(decode),
            generate: try Reference.generateStreamed.map(decode),
            embed: try decode(Reference.embedAnswer),
            models: try decode(Reference.list),
            information: try decode(Reference.information),
            pull: try Reference.pullStreamed.map(decode)
        )
    }

    #if HTTPClient
        static func root(_ api: Ollama.API) -> Ollama.API {
            Ollama.API(over: HTTP.Client.answered(by: Ollama.API.served(api)))
        }

        @Test
        func `every call of a fake is served over HTTP and read back`() async throws {
            let ollama = Self.root(try Self.api())
            let chat = Ollama.Chat.Request(model: "llama3.2", messages: [.init(role: .user, content: "Hi")])
            let generate = Ollama.Generate.Request(model: "gemma4", prompt: "Hi")

            #expect(try await ollama.chat.create(chat) == decode(Reference.toolStreamed[1]))
            #expect(try await collect(ollama.chat.stream(chat)).count == 2)
            #expect(try await ollama.generate.create(generate) == decode(Reference.generateStreamed[2]))
            #expect(try await collect(ollama.generate.stream(generate)).map(\.response) == [" Yes", ".", ""])
            #expect(
                try await ollama.embed.create(.init(model: "all-minilm", input: ["a"]))
                    == decode(Reference.embedAnswer)
            )
            #expect(try await ollama.models.list() == decode(Reference.list))
            #expect(try await ollama.models.show(.init(model: "llava")) == decode(Reference.information))
            #expect(try await collect(ollama.models.pull(.init(model: "llama3.2"))).map(\.status).last == "success")
            try await ollama.models.remove(.init(model: "llama3:13b"))
        }

        @Test
        func `a model that is not there is refused with Ollama's words`() async throws {
            let failure = Ollama.Failure.refused(.init(message: "model 'nowhere' not found"), .notFound)
            let ollama = Self.root(.failing(failure))
            let chat = Ollama.Chat.Request(model: "nowhere", messages: [])

            await #expect(throws: failure) { _ = try await ollama.chat.create(chat) }
            await #expect(throws: failure) { _ = try await ollama.models.show(.init(model: "nowhere")) }
            await #expect(throws: failure) { try await ollama.models.remove(.init(model: "nowhere")) }
        }

        @Test
        func `a streamed call to a model that is not there throws Ollama's words when read`() async throws {
            let network = client(status: .notFound, [[Byte](utf8: #"{"error":"model 'nowhere' not found"}"#)])
            let chunks = try await Ollama.API(over: network).chat.stream(.init(model: "nowhere", messages: []))

            await #expect(throws: Ollama.Failure.refused(.init(message: "model 'nowhere' not found"), .notFound)) {
                _ = try await collect(chunks)
            }
        }

        @Test
        func `a server that is not running is unreachable`() async throws {
            let network = HTTP.Client(send: { _ throws(HTTP.Client.Error) in throw .unreachable })
            let ollama = Ollama.API(over: network)

            await #expect(throws: Ollama.Failure.unreachable) { _ = try await ollama.models.list() }
            await #expect(throws: Ollama.Failure.unreachable) {
                _ = try await ollama.generate.stream(.init(model: "gemma4"))
            }
        }
    #endif
}
