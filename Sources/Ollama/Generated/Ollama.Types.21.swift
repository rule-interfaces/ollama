public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var role: String
        public var model: String
        public var usage: Ollama.AnthropicMessagesResponse.Usage
        public var content: [Ollama.AnthropicMessagesResponse.Content]?
        public var stopReason: String?
        public var stopSequence: String?

        public init(
            id: String,
            type: String,
            role: String,
            model: String,
            usage: Ollama.AnthropicMessagesResponse.Usage,
            content: [Ollama.AnthropicMessagesResponse.Content]? = nil,
            stopReason: String? = nil,
            stopSequence: String? = nil
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.model = model
            self.usage = usage
            self.content = content
            self.stopReason = stopReason
            self.stopSequence = stopSequence
        }
    }
}

extension Ollama.AnthropicMessagesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String?
        public var id: String?
        public var name: String?
        public var input: JSON?
        public var thinking: String?
        public var signature: String?

        public init(type: String, text: String? = nil, id: String? = nil, name: String? = nil, input: JSON? = nil, thinking: String? = nil, signature: String? = nil) {
            self.type = type
            self.text = text
            self.id = id
            self.name = name
            self.input = input
            self.thinking = thinking
            self.signature = signature
        }
    }
}

extension Ollama.AnthropicMessagesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cacheReadInputTokens: Int64?

        public init(inputTokens: Int64, outputTokens: Int64, cacheReadInputTokens: Int64? = nil) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
        }
    }
}
