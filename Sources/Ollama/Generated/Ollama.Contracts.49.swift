public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Generate: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var generate: Ollama.Path.Api.Generate { .init(contract: contract) }
}

extension Ollama.Path.Api.Generate {
    public func create(
        model: String,
        prompt: String? = nil,
        suffix: String? = nil,
        images: [String]? = nil,
        format: OllamaContracts.API.Api.Generate.Request.Create.Format? = nil,
        system: String? = nil,
        think: Ollama.ThinkValue? = nil,
        raw: Bool? = nil,
        keepAlive: OllamaContracts.API.Api.Generate.Request.Create.KeepAlive? = nil,
        options: Ollama.ModelOptions? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> Ollama.GenerateResponse {
        try await self.contract.api.generate.create(
            OllamaContracts.API.Api.Generate.Request.Create(
                model: model,
                prompt: prompt,
                suffix: suffix,
                images: images,
                format: format,
                system: system,
                think: think,
                raw: raw,
                keepAlive: keepAlive,
                options: options,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }

    public func createStream(
        model: String,
        prompt: String? = nil,
        suffix: String? = nil,
        images: [String]? = nil,
        format: OllamaContracts.API.Api.Generate.Request.Create.Format? = nil,
        system: String? = nil,
        think: Ollama.ThinkValue? = nil,
        raw: Bool? = nil,
        keepAlive: OllamaContracts.API.Api.Generate.Request.Create.KeepAlive? = nil,
        options: Ollama.ModelOptions? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.GenerateStreamEvent, Ollama.Failure> {
        try await self.contract.api.generate.createStream(
            OllamaContracts.API.Api.Generate.Request.Create(
                model: model,
                prompt: prompt,
                suffix: suffix,
                images: images,
                format: format,
                system: system,
                think: think,
                raw: raw,
                keepAlive: keepAlive,
                options: options,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }
}
