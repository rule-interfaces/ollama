public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Models: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var models: Ollama.Path.V1.Models { .init(contract: contract) }
}

extension Ollama.Path.V1.Models {
    public func list() async throws(Ollama.Failure) -> Ollama.OpenAIModelList { try await self.contract.v1.models.list() }
}
