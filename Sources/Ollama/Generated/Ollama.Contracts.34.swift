public import Ollama_Types

extension Ollama.Path {
    public struct V1: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path {
    public var v1: Ollama.Path.V1 { .init(contract: contract) }
}
