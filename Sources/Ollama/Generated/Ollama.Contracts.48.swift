public import Ollama_Types

extension Ollama.Path {
    public struct Api: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path {
    public var api: Ollama.Path.Api { .init(contract: contract) }
}
