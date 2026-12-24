#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Ollama
    import Ollama_HTTP_Client
    import Ollama_Test_Support
    import Synchronization
    import Testing

    @Suite
    struct `Ollama Tests` {}

    extension `Ollama Tests` {
        @Test
        func `the client sends each call to the local server, or to another base and its path`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Ollama.API.served(.answering())
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                var served = request
                served.target = IETF.RFC.`9110`.Target(unchecked: "/api/tags")
                return await fake(served)
            }
            _ = try await Ollama.API(over: Ollama.client(over: network)).models.list()
            for base in ["https://models.example.com/ollama/", "http://10.0.0.7:11434"] {
                let other = Ollama.client(base: try IETF.RFC.`3986`.URI(base), over: network)
                _ = try await Ollama.API(over: other).models.list()
            }
            #expect(
                asked.withLock { $0.map(\.target.reference) } == [
                    "http://localhost:11434/api/tags",
                    "https://models.example.com/ollama/api/tags",
                    "http://10.0.0.7:11434/api/tags",
                ]
            )
        }
    }
#endif
