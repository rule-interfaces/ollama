public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyBalanceLimit: Hashable, Sendable, JSON.Coded {
        public var remainingPercent: Double
        public var resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(remainingPercent: Double, resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.remainingPercent = remainingPercent
            self.resetsAt = resetsAt
        }
    }
}
