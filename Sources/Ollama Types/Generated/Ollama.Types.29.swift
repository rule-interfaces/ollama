public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateResponse: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var createdAt: String?
        public var response: String?
        public var thinking: String?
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
            createdAt: String? = nil,
            response: String? = nil,
            thinking: String? = nil,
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
            self.response = response
            self.thinking = thinking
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
