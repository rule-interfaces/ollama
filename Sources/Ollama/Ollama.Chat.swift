public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            func stream(
                _ request: Ollama.Chat.Request
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Chat.Response>

            func create(
                _ request: Ollama.Chat.Request
            ) async throws(Ollama.Failure) -> Ollama.Chat.Response
        }
    }
}

extension Ollama.Chat: HTTP.Interface {}
