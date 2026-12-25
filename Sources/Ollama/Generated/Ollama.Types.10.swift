public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITextCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var created: Int64
        public var model: String
        public var choices: [Ollama.OpenAITextCompletionResponse.Choices]
        public var systemFingerprint: String?
        public var usage: Ollama.OpenAIGenerationUsage?

        public init(
            id: String,
            object: String,
            created: Int64,
            model: String,
            choices: [Ollama.OpenAITextCompletionResponse.Choices],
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

extension Ollama.OpenAITextCompletionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var text: String
        public var finishReason: String?
        public var logprobs: JSON?

        public init(index: Int64, text: String, finishReason: String? = nil, logprobs: JSON? = nil) {
            self.index = index
            self.text = text
            self.finishReason = finishReason
            self.logprobs = logprobs
        }
    }
}
