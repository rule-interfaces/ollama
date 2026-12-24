public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Embed: Embed.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: Ollama.Embed.Request
            ) async throws(Ollama.Failure) -> Ollama.Embed.Response
        }
    }
}

extension Ollama.Embed: HTTP.Interface {}
