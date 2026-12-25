public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedBalance: Hashable, Sendable, JSON.Coded {
        public var balanceUsd: Double
        public var allowanceUsd: Double
        public var period: Ollama.IncludedBalance.Period

        public init(balanceUsd: Double, allowanceUsd: Double, period: Ollama.IncludedBalance.Period) {
            self.balanceUsd = balanceUsd
            self.allowanceUsd = allowanceUsd
            self.period = period
        }
    }
}

extension Ollama.IncludedBalance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Period: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var until: String

        public init(from: String, until: String) {
            self.from = from
            self.until = until
        }
    }
}
