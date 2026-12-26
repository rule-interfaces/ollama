public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.from = from
            self.until = until
        }
    }
}
