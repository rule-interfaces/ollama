public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Completions: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var completions: Ollama.Path.V1.Completions { .init(contract: contract) }
}

extension Ollama.Path.V1.Completions {
    public func create(
        model: String,
        prompt: String,
        streamOptions: OllamaContracts.API.V1.Completions.Request.Create.StreamOptions? = nil,
        maxTokens: Int64? = nil,
        seed: Int64? = nil,
        stop: OllamaContracts.API.V1.Completions.Request.Create.Stop? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        suffix: String? = nil,
        logprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> Ollama.OpenAITextCompletionResponse {
        try await self.contract.v1.completions.create(
            OllamaContracts.API.V1.Completions.Request.Create(
                model: model,
                prompt: prompt,
                streamOptions: streamOptions,
                maxTokens: maxTokens,
                seed: seed,
                stop: stop,
                temperature: temperature,
                topP: topP,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                suffix: suffix,
                logprobs: logprobs
            )
        )
    }

    public func createStream(
        model: String,
        prompt: String,
        streamOptions: OllamaContracts.API.V1.Completions.Request.Create.StreamOptions? = nil,
        maxTokens: Int64? = nil,
        seed: Int64? = nil,
        stop: OllamaContracts.API.V1.Completions.Request.Create.Stop? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        suffix: String? = nil,
        logprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAITextCompletionChunk, Ollama.Failure> {
        try await self.contract.v1.completions.createStream(
            OllamaContracts.API.V1.Completions.Request.Create(
                model: model,
                prompt: prompt,
                streamOptions: streamOptions,
                maxTokens: maxTokens,
                seed: seed,
                stop: stop,
                temperature: temperature,
                topP: topP,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                suffix: suffix,
                logprobs: logprobs
            )
        )
    }
}
