public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Ollama.Failure) -> Ollama.Model.List

            func show(
                _ request: Ollama.Model.Show.Request
            ) async throws(Ollama.Failure) -> Ollama.Model.Information

            func pull(
                _ request: Ollama.Model.Pull.Request
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Model.Pull.Status>

            func remove(
                _ removal: Ollama.Model.Removal
            ) async throws(Ollama.Failure)
        }
    }
}

extension Ollama.Models: HTTP.Interface {}
