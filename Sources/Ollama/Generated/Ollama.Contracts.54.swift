public import Ollama_Types

extension Ollama.Path.Api {
    public struct Show: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var show: Ollama.Path.Api.Show { .init(contract: contract) }
}

extension Ollama.Path.Api.Show {
    public func create(model: String, verbose: Bool? = nil) async throws(Ollama.Failure) -> Ollama.ShowResponse {
        try await self.contract.api.show.create(OllamaContracts.API.Api.Show.Request.Create(model: model, verbose: verbose))
    }
}
