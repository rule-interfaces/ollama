public import Ollama_Types

extension Ollama {
    public struct Path: Sendable {
        package let contract: OllamaContracts.API

        public init(_ api: OllamaContracts.API) { contract = api }
    }
}
