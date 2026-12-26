public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Push: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var push: Ollama.Path.Api.Push { .init(contract: contract) }
}

extension Ollama.Path.Api.Push {
    public func create(model: String, insecure: Bool? = nil) async throws(Ollama.Failure) -> Ollama.StatusResponse {
        try await self.contract.api.push.create(OllamaContracts.API.Api.Push.Request.Create(model: model, insecure: insecure))
    }

    public func createStream(model: String, insecure: Bool? = nil) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.StatusEvent, Ollama.Failure> {
        try await self.contract.api.push.createStream(OllamaContracts.API.Api.Push.Request.Create(model: model, insecure: insecure))
    }
}
