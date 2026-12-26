public import Ollama_Types

extension Ollama.Path.Api {
    public struct Delete: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var delete: Ollama.Path.Api.Delete { .init(contract: contract) }
}

extension Ollama.Path.Api.Delete {
    public func delete(model: String) async throws(Ollama.Failure) { try await self.contract.api.delete.delete(OllamaContracts.API.Api.Delete.Request.Delete(model: model)) }
}
