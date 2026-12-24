public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func stream(
                _ request: Ollama.Generate.Request
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Generate.Response>

            func create(
                _ request: Ollama.Generate.Request
            ) async throws(Ollama.Failure) -> Ollama.Generate.Response
        }
    }
}

extension Ollama.Generate: HTTP.Interface {}
