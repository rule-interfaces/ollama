public import Ollama_Types

extension Ollama.Path.Api {
    public struct Ps: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var ps: Ollama.Path.Api.Ps { .init(contract: contract) }
}

extension Ollama.Path.Api.Ps {
    public func get() async throws(Ollama.Failure) -> Ollama.PsResponse { try await self.contract.api.ps.get() }
}
