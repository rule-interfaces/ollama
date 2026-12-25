public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIChatCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var created: Int64
        public var model: String
        public var choices: [Ollama.OpenAIChatCompletionResponse.Choices]
        public var systemFingerprint: String?
        public var usage: Ollama.OpenAIGenerationUsage?

        public init(
            id: String,
            object: String,
            created: Int64,
            model: String,
            choices: [Ollama.OpenAIChatCompletionResponse.Choices],
            systemFingerprint: String? = nil,
            usage: Ollama.OpenAIGenerationUsage? = nil
        ) {
            self.id = id
            self.object = object
            self.created = created
            self.model = model
            self.choices = choices
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}

extension Ollama.OpenAIChatCompletionResponse.Choices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String?
        public var reasoning: String?
        public var toolCalls: [Ollama.OpenAIChatToolCall]?

        public init(role: String, content: String? = nil, reasoning: String? = nil, toolCalls: [Ollama.OpenAIChatToolCall]? = nil) {
            self.role = role
            self.content = content
            self.reasoning = reasoning
            self.toolCalls = toolCalls
        }
    }
}

extension Ollama.OpenAIChatCompletionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var message: Ollama.OpenAIChatCompletionResponse.Choices.Message
        public var finishReason: String?
        public var logprobs: JSON?

        public init(index: Int64, message: Ollama.OpenAIChatCompletionResponse.Choices.Message, finishReason: String? = nil, logprobs: JSON? = nil) {
            self.index = index
            self.message = message
            self.finishReason = finishReason
            self.logprobs = logprobs
        }
    }
}
