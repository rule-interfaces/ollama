public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceResponse: Hashable, Sendable, JSON.Coded {
        public var included: Ollama.BalanceResponse.Included
        public var purchased: Ollama.BalanceResponse.Purchased

        public init(included: Ollama.BalanceResponse.Included, purchased: Ollama.BalanceResponse.Purchased) {
            self.included = included
            self.purchased = purchased
        }
    }
}

extension Ollama.BalanceResponse {
    public enum Included: Hashable, Sendable, JSON.Coded {
        indirect case includedBalance(Ollama.IncludedBalance)
        indirect case legacyIncludedBalance(Ollama.LegacyIncludedBalance)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Ollama.has(json, ["balance_usd", "allowance_usd", "period"]) { return .includedBalance(try Ollama.IncludedBalance.coder.parse(json: json)) }
                    if json.isObject && Ollama.has(json, ["session", "weekly"]) { return .legacyIncludedBalance(try Ollama.LegacyIncludedBalance.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .includedBalance(let value): try Ollama.IncludedBalance.coder.json(value)
                    case .legacyIncludedBalance(let value): try Ollama.LegacyIncludedBalance.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.BalanceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchased: Hashable, Sendable, JSON.Coded {
        public var balanceUsd: Double

        public init(balanceUsd: Double) {
            self.balanceUsd = balanceUsd
        }
    }
}
