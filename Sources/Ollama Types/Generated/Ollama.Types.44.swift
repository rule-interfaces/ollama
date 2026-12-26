public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageResponse: Hashable, Sendable, JSON.Coded {
        public var range: Ollama.UsageResponse.Range
        public var scope: Ollama.UsageResponse.Scope
        public var granularity: Ollama.UsageResponse.Granularity
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totals: Ollama.UsageSummary
        public var buckets: [Ollama.UsageBucket]
        public var groupBy: String?

        public init(
            range: Ollama.UsageResponse.Range,
            scope: Ollama.UsageResponse.Scope,
            granularity: Ollama.UsageResponse.Granularity,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totals: Ollama.UsageSummary,
            buckets: [Ollama.UsageBucket],
            groupBy: String? = nil
        ) {
            self.range = range
            self.scope = scope
            self.granularity = granularity
            self.from = from
            self.until = until
            self.totals = totals
            self.buckets = buckets
            self.groupBy = groupBy
        }
    }
}

extension Ollama.UsageResponse.Range {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "24h": ._24H
            case "7d": ._7D
            case "30d": ._30D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._24H: "24h"
        case ._7D: "7d"
        case ._30D: "30d"
        case .other(let value): value
        }
    }
}

extension Ollama.UsageResponse.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "self": .`self`
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`self`: "self"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Ollama.UsageResponse.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hour": .hour
            case "day": .day
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hour: "hour"
        case .day: "day"
        case .other(let value): value
        }
    }
}

extension Ollama.UsageResponse {
    public enum Range: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _24H
        case _7D
        case _30D
        case other(String)
    }
}

extension Ollama.UsageResponse {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `self`
        case team
        case other(String)
    }
}

extension Ollama.UsageResponse {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hour
        case day
        case other(String)
    }
}
