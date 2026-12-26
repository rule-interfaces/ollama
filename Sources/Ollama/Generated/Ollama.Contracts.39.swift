public import HTTP
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Responses: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var responses: Ollama.Path.V1.Responses { .init(contract: contract) }
}

extension Ollama.Path.V1.Responses {
    public func create(
        model: String,
        input: OllamaContracts.API.V1.Responses.Request.Create.Input? = nil,
        instructions: String? = nil,
        tools: [OllamaContracts.API.V1.Responses.Request.Create.Tools]? = nil,
        truncation: OllamaContracts.API.V1.Responses.Request.Create.Truncation? = nil,
        maxOutputTokens: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        reasoning: OllamaContracts.API.V1.Responses.Request.Create.Reasoning? = nil,
        think: Bool? = nil,
        text: OllamaContracts.API.V1.Responses.Request.Create.Text? = nil
    ) async throws(Ollama.Failure) -> Ollama.OpenAIResponsesResponse {
        try await self.contract.v1.responses.create(
            OllamaContracts.API.V1.Responses.Request.Create(
                model: model,
                input: input,
                instructions: instructions,
                tools: tools,
                truncation: truncation,
                maxOutputTokens: maxOutputTokens,
                temperature: temperature,
                topP: topP,
                reasoning: reasoning,
                think: think,
                text: text
            )
        )
    }

    public func createStream(
        model: String,
        input: OllamaContracts.API.V1.Responses.Request.Create.Input? = nil,
        instructions: String? = nil,
        tools: [OllamaContracts.API.V1.Responses.Request.Create.Tools]? = nil,
        truncation: OllamaContracts.API.V1.Responses.Request.Create.Truncation? = nil,
        maxOutputTokens: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        reasoning: OllamaContracts.API.V1.Responses.Request.Create.Reasoning? = nil,
        think: Bool? = nil,
        text: OllamaContracts.API.V1.Responses.Request.Create.Text? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAIResponsesStreamEvent, Ollama.Failure> {
        try await self.contract.v1.responses.createStream(
            OllamaContracts.API.V1.Responses.Request.Create(
                model: model,
                input: input,
                instructions: instructions,
                tools: tools,
                truncation: truncation,
                maxOutputTokens: maxOutputTokens,
                temperature: temperature,
                topP: topP,
                reasoning: reasoning,
                think: think,
                text: text
            )
        )
    }
}
