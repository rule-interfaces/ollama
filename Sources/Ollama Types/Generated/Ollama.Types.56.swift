public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummary: Hashable, Sendable, JSON.Coded {
        public var requestCount: Int64
        public var usageUsd: Double?
        public var inputTokens: Int64?
        public var cachedInputTokens: Int64?
        public var outputTokens: Int64?
        public var groups: [Ollama.UsageGroup]?
        public var remainder: Ollama.UsageMetrics?

        public init(
            requestCount: Int64,
            usageUsd: Double? = nil,
            inputTokens: Int64? = nil,
            cachedInputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            groups: [Ollama.UsageGroup]? = nil,
            remainder: Ollama.UsageMetrics? = nil
        ) {
            self.requestCount = requestCount
            self.usageUsd = usageUsd
            self.inputTokens = inputTokens
            self.cachedInputTokens = cachedInputTokens
            self.outputTokens = outputTokens
            self.groups = groups
            self.remainder = remainder
        }
    }
}
