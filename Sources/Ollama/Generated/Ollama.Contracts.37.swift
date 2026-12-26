public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1.Chat {
    public struct Completions: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1.Chat {
    public var completions: Ollama.Path.V1.Chat.Completions { .init(contract: contract) }
}

extension Ollama.Path.V1.Chat.Completions {
    public func create(
        model: String,
        messages: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages],
        streamOptions: OllamaContracts.API.V1.Chat.Completions.Request.Create.StreamOptions? = nil,
        maxTokens: Int64? = nil,
        seed: Int64? = nil,
        stop: OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        maxCompletionTokens: Int64? = nil,
        responseFormat: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
        tools: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools]? = nil,
        reasoningEffort: String? = nil,
        reasoning: OllamaContracts.API.V1.Chat.Completions.Request.Create.Reasoning? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> Ollama.OpenAIChatCompletionResponse {
        try await self.contract.v1.chat.completions.create(
            OllamaContracts.API.V1.Chat.Completions.Request.Create(
                model: model,
                messages: messages,
                streamOptions: streamOptions,
                maxTokens: maxTokens,
                seed: seed,
                stop: stop,
                temperature: temperature,
                topP: topP,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                maxCompletionTokens: maxCompletionTokens,
                responseFormat: responseFormat,
                tools: tools,
                reasoningEffort: reasoningEffort,
                reasoning: reasoning,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }

    public func createStream(
        model: String,
        messages: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages],
        streamOptions: OllamaContracts.API.V1.Chat.Completions.Request.Create.StreamOptions? = nil,
        maxTokens: Int64? = nil,
        seed: Int64? = nil,
        stop: OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        maxCompletionTokens: Int64? = nil,
        responseFormat: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
        tools: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools]? = nil,
        reasoningEffort: String? = nil,
        reasoning: OllamaContracts.API.V1.Chat.Completions.Request.Create.Reasoning? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAIChatCompletionChunk, Ollama.Failure> {
        try await self.contract.v1.chat.completions.createStream(
            OllamaContracts.API.V1.Chat.Completions.Request.Create(
                model: model,
                messages: messages,
                streamOptions: streamOptions,
                maxTokens: maxTokens,
                seed: seed,
                stop: stop,
                temperature: temperature,
                topP: topP,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                maxCompletionTokens: maxCompletionTokens,
                responseFormat: responseFormat,
                tools: tools,
                reasoningEffort: reasoningEffort,
                reasoning: reasoning,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }
}
