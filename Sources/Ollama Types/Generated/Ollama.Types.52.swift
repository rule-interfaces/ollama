public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelSummary: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var model: String?
        public var remoteModel: String?
        public var remoteHost: String?
        public var modifiedAt: String?
        public var size: Int64?
        public var digest: String?
        public var details: Ollama.ModelSummary.Details?

        public init(
            name: String? = nil,
            model: String? = nil,
            remoteModel: String? = nil,
            remoteHost: String? = nil,
            modifiedAt: String? = nil,
            size: Int64? = nil,
            digest: String? = nil,
            details: Ollama.ModelSummary.Details? = nil
        ) {
            self.name = name
            self.model = model
            self.remoteModel = remoteModel
            self.remoteHost = remoteHost
            self.modifiedAt = modifiedAt
            self.size = size
            self.digest = digest
            self.details = details
        }
    }
}

extension Ollama.ModelSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var format: String?
        public var family: String?
        public var families: [String]?
        public var parameterSize: String?
        public var quantizationLevel: String?

        public init(format: String? = nil, family: String? = nil, families: [String]? = nil, parameterSize: String? = nil, quantizationLevel: String? = nil) {
            self.format = format
            self.family = family
            self.families = families
            self.parameterSize = parameterSize
            self.quantizationLevel = quantizationLevel
        }
    }
}
