public import Ollama_Types

extension Ollama.Path.Api {
    public struct Version: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var version: Ollama.Path.Api.Version { .init(contract: contract) }
}

extension Ollama.Path.Api.Version {
    public func get() async throws(Ollama.Failure) -> Ollama.VersionResponse { try await self.contract.api.version.get() }
}
