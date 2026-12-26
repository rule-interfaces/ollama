public import JSON
public import JSON_Macros

extension Ollama.Status {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public var digest: String?

        public var total: Int64?

        public var completed: Int64?

        public init(status: String? = nil, digest: String? = nil, total: Int64? = nil, completed: Int64? = nil) {
            self.status = status
            self.digest = digest
            self.total = total
            self.completed = completed
        }
    }
}
