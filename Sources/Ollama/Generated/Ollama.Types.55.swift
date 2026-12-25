public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyBalanceLimit: Hashable, Sendable, JSON.Coded {
        public var remainingPercent: Double
        public var resetsAt: String

        public init(remainingPercent: Double, resetsAt: String) {
            self.remainingPercent = remainingPercent
            self.resetsAt = resetsAt
        }
    }
}
