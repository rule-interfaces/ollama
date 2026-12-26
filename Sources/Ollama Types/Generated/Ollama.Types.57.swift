public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBucket: Hashable, Sendable, JSON.Coded {
        public var requestCount: Int64
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var usageUsd: Double?
        public var inputTokens: Int64?
        public var cachedInputTokens: Int64?
        public var outputTokens: Int64?
        public var groups: [Ollama.UsageGroup]?
        public var remainder: Ollama.UsageMetrics?
        public var partial: Bool?

        public init(
            requestCount: Int64,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            usageUsd: Double? = nil,
            inputTokens: Int64? = nil,
            cachedInputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            groups: [Ollama.UsageGroup]? = nil,
            remainder: Ollama.UsageMetrics? = nil,
            partial: Bool? = nil
        ) {
            self.requestCount = requestCount
            self.from = from
            self.until = until
            self.usageUsd = usageUsd
            self.inputTokens = inputTokens
            self.cachedInputTokens = cachedInputTokens
            self.outputTokens = outputTokens
            self.groups = groups
            self.remainder = remainder
            self.partial = partial
        }
    }
}
