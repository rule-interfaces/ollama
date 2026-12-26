public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Messages: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var messages: Ollama.Path.V1.Messages { .init(contract: contract) }
}

extension Ollama.Path.V1.Messages {
    public func create(
        _ headers: OllamaContracts.API.V1.Messages.Request.CreateHeaders,
        _ request: OllamaContracts.API.V1.Messages.Request.Create
    ) async throws(Ollama.Failure) -> Ollama.AnthropicMessagesResponse {
        try await self.contract.v1.messages.create(headers, request)
    }

    public func createStream(
        _ headers: OllamaContracts.API.V1.Messages.Request.CreateHeaders,
        _ request: OllamaContracts.API.V1.Messages.Request.Create
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.AnthropicMessagesStreamEvent, Ollama.Failure> {
        try await self.contract.v1.messages.createStream(headers, request)
    }
}
