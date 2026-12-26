public import Ollama_Types

extension Ollama.Path.Api {
    public struct Tags: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var tags: Ollama.Path.Api.Tags { .init(contract: contract) }
}

extension Ollama.Path.Api.Tags {
    public func get() async throws(Ollama.Failure) -> Ollama.ListResponse { try await self.contract.api.tags.get() }
}
