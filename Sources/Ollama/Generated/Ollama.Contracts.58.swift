public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Pull: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var pull: Ollama.Path.Api.Pull { .init(contract: contract) }
}

extension Ollama.Path.Api.Pull {
    public func create(model: String, insecure: Bool? = nil) async throws(Ollama.Failure) -> Ollama.StatusResponse {
        try await self.contract.api.pull.create(OllamaContracts.API.Api.Pull.Request.Create(model: model, insecure: insecure))
    }

    public func createStream(model: String, insecure: Bool? = nil) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.StatusEvent, Ollama.Failure> {
        try await self.contract.api.pull.createStream(OllamaContracts.API.Api.Pull.Request.Create(model: model, insecure: insecure))
    }
}
