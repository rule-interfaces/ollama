public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyIncludedBalance: Hashable, Sendable, JSON.Coded {
        public var session: Ollama.LegacyBalanceLimit
        public var weekly: Ollama.LegacyBalanceLimit

        public init(session: Ollama.LegacyBalanceLimit, weekly: Ollama.LegacyBalanceLimit) {
            self.session = session
            self.weekly = weekly
        }
    }
}
