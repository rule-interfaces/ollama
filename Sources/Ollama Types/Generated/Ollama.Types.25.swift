public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Ollama.AnthropicMessagesResponse.TypeValue
        public let role: Ollama.AnthropicMessagesResponse.Role
        public var model: String
        public var usage: Ollama.AnthropicMessagesResponse.Usage
        public var content: [Ollama.AnthropicMessagesResponse.Content]?
        public var stopReason: String?
        public var stopSequence: String?

        public init(
            id: String,
            model: String,
            usage: Ollama.AnthropicMessagesResponse.Usage,
            content: [Ollama.AnthropicMessagesResponse.Content]? = nil,
            stopReason: String? = nil,
            stopSequence: String? = nil
        ) {
            self.id = id
            self.model = model
            self.usage = usage
            self.content = content
            self.stopReason = stopReason
            self.stopSequence = stopSequence
            self.type = .message
            self.role = .assistant
        }

        private init(
            id: String,
            type: Ollama.AnthropicMessagesResponse.TypeValue,
            role: Ollama.AnthropicMessagesResponse.Role,
            model: String,
            usage: Ollama.AnthropicMessagesResponse.Usage,
            content: [Ollama.AnthropicMessagesResponse.Content]?,
            stopReason: String?,
            stopSequence: String?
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

extension Ollama.AnthropicMessagesResponse.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.AnthropicMessagesResponse.Role {
    public var description: String { rawValue }
}

extension Ollama.AnthropicMessagesResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension Ollama.AnthropicMessagesResponse {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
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
