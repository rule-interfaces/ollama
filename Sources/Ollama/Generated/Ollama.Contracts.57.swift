public import Ollama_Types

extension Ollama.Path.Api {
    public struct Copy: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var copy: Ollama.Path.Api.Copy { .init(contract: contract) }
}

extension Ollama.Path.Api.Copy {
    public func create(source: String, destination: String) async throws(Ollama.Failure) -> Ollama.StatusResponse {
        try await self.contract.api.copy.create(OllamaContracts.API.Api.Copy.Request.Create(source: source, destination: destination))
    }
}
