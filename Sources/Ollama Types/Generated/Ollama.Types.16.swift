public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Ollama.OpenAIResponsesResponse.Object
        public var createdAt: Int64
        public var status: String
        public var model: String
        public var output: [Ollama.OpenAIResponsesResponse.Output]
        public var completedAt: Int64?
        public var error: Ollama.OpenAIResponsesResponse.Error?
        public var incompleteDetails: Ollama.OpenAIResponsesResponse.IncompleteDetails?
        public var usage: Ollama.OpenAIResponsesResponse.Usage?

        public init(
            id: String,
            createdAt: Int64,
            status: String,
            model: String,
            output: [Ollama.OpenAIResponsesResponse.Output],
            completedAt: Int64? = nil,
            error: Ollama.OpenAIResponsesResponse.Error? = nil,
            incompleteDetails: Ollama.OpenAIResponsesResponse.IncompleteDetails? = nil,
            usage: Ollama.OpenAIResponsesResponse.Usage? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.status = status
            self.model = model
            self.output = output
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.usage = usage
            self.object = .response
        }

        private init(
            id: String,
            object: Ollama.OpenAIResponsesResponse.Object,
            createdAt: Int64,
            status: String,
            model: String,
            output: [Ollama.OpenAIResponsesResponse.Output],
            completedAt: Int64?,
            error: Ollama.OpenAIResponsesResponse.Error?,
            incompleteDetails: Ollama.OpenAIResponsesResponse.IncompleteDetails?,
            usage: Ollama.OpenAIResponsesResponse.Usage?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.status = status
            self.model = model
            self.output = output
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.usage = usage
        }
    }
}

extension Ollama.OpenAIResponsesResponse.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAIResponsesResponse.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}

extension Ollama.OpenAIResponsesResponse.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}

extension Ollama.OpenAIResponsesResponse.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64?

        public init(cachedTokens: Int64? = nil) {
            self.cachedTokens = cachedTokens
        }
    }
}

extension Ollama.OpenAIResponsesResponse.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64?

        public init(reasoningTokens: Int64? = nil) {
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension Ollama.OpenAIResponsesResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension Ollama.OpenAIResponsesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var status: String?
        public var role: String?
        public var content: [Ollama.OpenAIResponsesResponse.Output.Content]?
        public var callId: String?
        public var name: String?
        public var arguments: String?
        public var summary: [Ollama.OpenAIResponsesResponse.Output.Summary]?

        public init(
            id: String,
            type: String,
            status: String? = nil,
            role: String? = nil,
            content: [Ollama.OpenAIResponsesResponse.Output.Content]? = nil,
            callId: String? = nil,
            name: String? = nil,
            arguments: String? = nil,
            summary: [Ollama.OpenAIResponsesResponse.Output.Summary]? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.role = role
            self.content = content
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.summary = summary
        }
    }
}

extension Ollama.OpenAIResponsesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?

        public init(code: String? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Ollama.OpenAIResponsesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension Ollama.OpenAIResponsesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64?
        public var outputTokens: Int64?
        public var totalTokens: Int64?
        public var inputTokensDetails: Ollama.OpenAIResponsesResponse.Usage.InputTokensDetails?
        public var outputTokensDetails: Ollama.OpenAIResponsesResponse.Usage.OutputTokensDetails?

        public init(
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            totalTokens: Int64? = nil,
            inputTokensDetails: Ollama.OpenAIResponsesResponse.Usage.InputTokensDetails? = nil,
            outputTokensDetails: Ollama.OpenAIResponsesResponse.Usage.OutputTokensDetails? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokensDetails = outputTokensDetails
        }
    }
}
