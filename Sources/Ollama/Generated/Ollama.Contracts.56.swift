public import Ollama_Types

extension Ollama.Path.Api {
    public struct Blobs: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var blobs: Ollama.Path.Api.Blobs { .init(contract: contract) }
}
