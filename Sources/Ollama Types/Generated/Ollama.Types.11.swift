public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITextCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Ollama.OpenAITextCompletionResponse.Object
        public var created: Int64
        public var model: String
        public var choices: [Ollama.OpenAITextCompletionResponse.Choices]
        public var systemFingerprint: String?
        public var usage: Ollama.OpenAIGenerationUsage?

        public init(id: String, created: Int64, model: String, choices: [Ollama.OpenAITextCompletionResponse.Choices], systemFingerprint: String? = nil, usage: Ollama.OpenAIGenerationUsage? = nil) {
            self.id = id
            self.created = created
            self.model = model
            self.choices = choices
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.object = .textCompletion
        }

        private init(
            id: String,
            object: Ollama.OpenAITextCompletionResponse.Object,
            created: Int64,
            model: String,
            choices: [Ollama.OpenAITextCompletionResponse.Choices],
            systemFingerprint: String?,
            usage: Ollama.OpenAIGenerationUsage?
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

extension Ollama.OpenAITextCompletionResponse.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAITextCompletionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textCompletion = "text_completion"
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
