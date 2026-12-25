public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ps: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var model: String?
        public var size: Int64?
        public var digest: String?
        public var details: JSON?
        public var expiresAt: String?
        public var sizeVram: Int64?
        public var contextLength: Int64?

        public init(
            name: String? = nil,
            model: String? = nil,
            size: Int64? = nil,
            digest: String? = nil,
            details: JSON? = nil,
            expiresAt: String? = nil,
            sizeVram: Int64? = nil,
            contextLength: Int64? = nil
        ) {
            self.name = name
            self.model = model
            self.size = size
            self.digest = digest
            self.details = details
            self.expiresAt = expiresAt
            self.sizeVram = sizeVram
            self.contextLength = contextLength
        }
    }
}
