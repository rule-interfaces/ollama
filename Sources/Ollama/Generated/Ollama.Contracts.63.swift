public import Ollama_Types

extension Ollama.Path.Api {
    public struct WebFetch: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var webFetch: Ollama.Path.Api.WebFetch { .init(contract: contract) }
}

extension Ollama.Path.Api.WebFetch {
    public func create(url: String) async throws(Ollama.Failure) -> Ollama.WebFetchResponse { try await self.contract.api.webFetch.create(OllamaContracts.API.Api.WebFetch.Request.Create(url: url)) }
}
