public import Ollama_Types

extension Ollama.Path.Api {
    public struct Usage: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var usage: Ollama.Path.Api.Usage { .init(contract: contract) }
}

extension Ollama.Path.Api.Usage {
    public func get(
        range: OllamaContracts.API.Api.Usage.Request.GetQuery.Range? = nil,
        scope: OllamaContracts.API.Api.Usage.Request.GetQuery.Scope? = nil,
        groupBy: String? = nil
    ) async throws(Ollama.Failure) -> Ollama.UsageResponse {
        try await self.contract.api.usage.get(OllamaContracts.API.Api.Usage.Request.GetQuery(range: range, scope: scope, groupBy: groupBy))
    }
}
