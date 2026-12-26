public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Chat: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var chat: Ollama.Path.V1.Chat { .init(contract: contract) }
}
