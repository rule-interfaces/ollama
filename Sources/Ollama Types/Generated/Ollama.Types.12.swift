public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITextCompletionChunk: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var created: Int64
        public var model: String
        public var choices: [Ollama.OpenAITextCompletionChunk.Choices]
        public var systemFingerprint: String?
        public var usage: Ollama.OpenAIGenerationUsage?

        public init(
            id: String,
            object: String,
            created: Int64,
            model: String,
            choices: [Ollama.OpenAITextCompletionChunk.Choices],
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

extension Ollama.OpenAITextCompletionChunk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var index: Int64
        public var finishReason: String?
        public var logprobs: JSON?

        public init(text: String, index: Int64, finishReason: String? = nil, logprobs: JSON? = nil) {
            self.text = text
            self.index = index
            self.finishReason = finishReason
            self.logprobs = logprobs
        }
    }
}
