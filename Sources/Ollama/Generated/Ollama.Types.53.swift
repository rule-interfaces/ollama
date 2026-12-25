public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageGroup: Hashable, Sendable, JSON.Coded {
        public var requestCount: Int64
        public var model: String
        public var usageUsd: Double?
        public var inputTokens: Int64?
        public var cachedInputTokens: Int64?
        public var outputTokens: Int64?

        public init(requestCount: Int64, model: String, usageUsd: Double? = nil, inputTokens: Int64? = nil, cachedInputTokens: Int64? = nil, outputTokens: Int64? = nil) {
            self.requestCount = requestCount
            self.model = model
            self.usageUsd = usageUsd
            self.inputTokens = inputTokens
            self.cachedInputTokens = cachedInputTokens
            self.outputTokens = outputTokens
        }
    }
}
