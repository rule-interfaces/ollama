public import Ollama_Types

extension Ollama.Path.Api {
    public struct WebSearch: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var webSearch: Ollama.Path.Api.WebSearch { .init(contract: contract) }
}

extension Ollama.Path.Api.WebSearch {
    public func create(query: String, maxResults: Int64? = nil) async throws(Ollama.Failure) -> Ollama.WebSearchResponse {
        try await self.contract.api.webSearch.create(OllamaContracts.API.Api.WebSearch.Request.Create(query: query, maxResults: maxResults))
    }
}
