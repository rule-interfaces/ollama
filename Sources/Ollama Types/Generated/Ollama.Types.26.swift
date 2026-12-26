public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessagesStreamEvent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var index: Int64?
        public var message: Ollama.AnthropicMessagesResponse?
        public var contentBlock: JSON?
        public var delta: Ollama.AnthropicMessagesStreamEvent.Delta?
        public var usage: Ollama.AnthropicMessagesStreamEvent.Usage?
        public var error: Ollama.AnthropicMessagesStreamEvent.Error?

        public init(
            type: String,
            index: Int64? = nil,
            message: Ollama.AnthropicMessagesResponse? = nil,
            contentBlock: JSON? = nil,
            delta: Ollama.AnthropicMessagesStreamEvent.Delta? = nil,
            usage: Ollama.AnthropicMessagesStreamEvent.Usage? = nil,
            error: Ollama.AnthropicMessagesStreamEvent.Error? = nil
        ) {
            self.type = type
            self.index = index
            self.message = message
            self.contentBlock = contentBlock
            self.delta = delta
            self.usage = usage
            self.error = error
        }
    }
}

extension Ollama.AnthropicMessagesStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?
        public var partialJson: String?
        public var thinking: String?
        public var signature: String?
        public var stopReason: String?
        public var stopSequence: String?

        public init(type: String? = nil, text: String? = nil, partialJson: String? = nil, thinking: String? = nil, signature: String? = nil, stopReason: String? = nil, stopSequence: String? = nil) {
            self.type = type
            self.text = text
            self.partialJson = partialJson
            self.thinking = thinking
            self.signature = signature
            self.stopReason = stopReason
            self.stopSequence = stopSequence
        }
    }
}

extension Ollama.AnthropicMessagesStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var outputTokens: Int64?

        public init(inputTokens: Int64? = nil, cacheReadInputTokens: Int64? = nil, outputTokens: Int64? = nil) {
            self.inputTokens = inputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.outputTokens = outputTokens
        }
    }
}

extension Ollama.AnthropicMessagesStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var message: String?

        public init(type: String? = nil, message: String? = nil) {
            self.type = type
            self.message = message
        }
    }
}
