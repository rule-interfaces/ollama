public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Chat: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var chat: Ollama.Path.Api.Chat { .init(contract: contract) }
}

extension Ollama.Path.Api.Chat {
    public func create(
        model: String,
        messages: [Ollama.ChatMessage],
        tools: [Ollama.ToolDefinition]? = nil,
        format: OllamaContracts.API.Api.Chat.Request.Create.Format? = nil,
        options: Ollama.ModelOptions? = nil,
        think: Ollama.ThinkValue? = nil,
        keepAlive: OllamaContracts.API.Api.Chat.Request.Create.KeepAlive? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> Ollama.ChatResponse {
        try await self.contract.api.chat.create(
            OllamaContracts.API.Api.Chat.Request.Create(
                model: model,
                messages: messages,
                tools: tools,
                format: format,
                options: options,
                think: think,
                keepAlive: keepAlive,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }

    public func createStream(
        model: String,
        messages: [Ollama.ChatMessage],
        tools: [Ollama.ToolDefinition]? = nil,
        format: OllamaContracts.API.Api.Chat.Request.Create.Format? = nil,
        options: Ollama.ModelOptions? = nil,
        think: Ollama.ThinkValue? = nil,
        keepAlive: OllamaContracts.API.Api.Chat.Request.Create.KeepAlive? = nil,
        logprobs: Bool? = nil,
        topLogprobs: Int64? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.ChatStreamEvent, Ollama.Failure> {
        try await self.contract.api.chat.createStream(
            OllamaContracts.API.Api.Chat.Request.Create(
                model: model,
                messages: messages,
                tools: tools,
                format: format,
                options: options,
                think: think,
                keepAlive: keepAlive,
                logprobs: logprobs,
                topLogprobs: topLogprobs
            )
        )
    }
}
