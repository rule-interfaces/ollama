public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatResponse: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: Ollama.ChatResponse.Message?
        public var done: Bool?
        public var doneReason: String?
        public var totalDuration: Int64?
        public var loadDuration: Int64?
        public var promptEvalCount: Int64?
        public var promptEvalCachedCount: Int64?
        public var promptEvalDuration: Int64?
        public var evalCount: Int64?
        public var evalDuration: Int64?
        public var logprobs: [Ollama.Logprob]?

        public init(
            model: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: Ollama.ChatResponse.Message? = nil,
            done: Bool? = nil,
            doneReason: String? = nil,
            totalDuration: Int64? = nil,
            loadDuration: Int64? = nil,
            promptEvalCount: Int64? = nil,
            promptEvalCachedCount: Int64? = nil,
            promptEvalDuration: Int64? = nil,
            evalCount: Int64? = nil,
            evalDuration: Int64? = nil,
            logprobs: [Ollama.Logprob]? = nil
        ) {
            self.model = model
            self.createdAt = createdAt
            self.message = message
            self.done = done
            self.doneReason = doneReason
            self.totalDuration = totalDuration
            self.loadDuration = loadDuration
            self.promptEvalCount = promptEvalCount
            self.promptEvalCachedCount = promptEvalCachedCount
            self.promptEvalDuration = promptEvalDuration
            self.evalCount = evalCount
            self.evalDuration = evalDuration
            self.logprobs = logprobs
        }
    }
}

extension Ollama.ChatResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?
        public var thinking: String?
        public var toolCalls: [Ollama.ToolCall]?
        public var images: [String]?

        public init(role: String? = nil, content: String? = nil, thinking: String? = nil, toolCalls: [Ollama.ToolCall]? = nil, images: [String]? = nil) {
            self.role = role
            self.content = content
            self.thinking = thinking
            self.toolCalls = toolCalls
            self.images = images
        }
    }
}
