public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Audio: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var audio: Ollama.Path.V1.Audio { .init(contract: contract) }
}
