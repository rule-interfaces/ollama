public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Model: Sendable {
        package let contract: OllamaContracts.API
        package let model: String
    }
}

extension Ollama.Path.V1 {
    public func model(_ model: String) -> Ollama.Path.V1.Model { .init(contract: contract, model: model) }
}

extension Ollama.Path.V1.Model {
    public func get() async throws(Ollama.Failure) -> Ollama.OpenAIModel { try await self.contract.v1.models.get(model: self.model) }
}
