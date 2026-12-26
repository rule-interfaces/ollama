public import Ollama_Types

extension Ollama.Path.Api {
    public struct Embed: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var embed: Ollama.Path.Api.Embed { .init(contract: contract) }
}

extension Ollama.Path.Api.Embed {
    public func create(
        model: String,
        input: OllamaContracts.API.Api.EmbedValue.Request.Create.Input,
        truncate: Bool? = nil,
        dimensions: Int64? = nil,
        keepAlive: String? = nil,
        options: Ollama.ModelOptions? = nil
    ) async throws(Ollama.Failure) -> Ollama.EmbedResponse {
        try await self.contract.api.embedValue.create(
            OllamaContracts.API.Api.EmbedValue.Request.Create(model: model, input: input, truncate: truncate, dimensions: dimensions, keepAlive: keepAlive, options: options)
        )
    }
}
