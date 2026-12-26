public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShowResponse: Hashable, Sendable, JSON.Coded {
        public var thinking: Ollama.Thinking?
        public var parameters: String?
        public var license: String?
        public var licenses: [String]?
        public var modifiedAt: String?
        public var details: JSON?
        public var template: String?
        public var renderer: String?
        public var parser: String?
        public var templateSource: String?
        public var capabilities: [String]?
        public var modelInfo: JSON?
        public var modelfile: String?

        public init(
            thinking: Ollama.Thinking? = nil,
            parameters: String? = nil,
            license: String? = nil,
            licenses: [String]? = nil,
            modifiedAt: String? = nil,
            details: JSON? = nil,
            template: String? = nil,
            renderer: String? = nil,
            parser: String? = nil,
            templateSource: String? = nil,
            capabilities: [String]? = nil,
            modelInfo: JSON? = nil,
            modelfile: String? = nil
        ) {
            self.thinking = thinking
            self.parameters = parameters
            self.license = license
            self.licenses = licenses
            self.modifiedAt = modifiedAt
            self.details = details
            self.template = template
            self.renderer = renderer
            self.parser = parser
            self.templateSource = templateSource
            self.capabilities = capabilities
            self.modelInfo = modelInfo
            self.modelfile = modelfile
        }
    }
}
