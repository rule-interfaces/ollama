public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OllamaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var systemone: OllamaContracts.API.V1.Systemone { get }
            var chat: OllamaContracts.API.V1.Chat { get }
            var completions: OllamaContracts.API.V1.Completions { get }
            var responses: OllamaContracts.API.V1.Responses { get }
            var audio: OllamaContracts.API.V1.Audio { get }
            var models: OllamaContracts.API.V1.Models { get }
            var embeddings: OllamaContracts.API.V1.Embeddings { get }
            var messages: OllamaContracts.API.V1.Messages { get }
        }
    }
}

extension OllamaContracts.API.V1: HTTP.Interface {}
