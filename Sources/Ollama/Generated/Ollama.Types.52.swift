public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenLogprob: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var logprob: Double?
        public var bytes: [Int64]?

        public init(token: String? = nil, logprob: Double? = nil, bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}
