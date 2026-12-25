public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var systemone: Ollama.API.V1.Systemone { get }
            var chat: Ollama.API.V1.Chat { get }
            var completions: Ollama.API.V1.Completions { get }
            var responses: Ollama.API.V1.Responses { get }
            var audio: Ollama.API.V1.Audio { get }
            var models: Ollama.API.V1.Models { get }
            var embeddings: Ollama.API.V1.Embeddings { get }
            var messages: Ollama.API.V1.Messages { get }
        }
    }
}

extension Ollama.API.V1: HTTP.Interface {}
