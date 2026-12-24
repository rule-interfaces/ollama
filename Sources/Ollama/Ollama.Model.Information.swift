public import IETF_RFC_3339
public import IETF_RFC_8259

extension Ollama.Model {
    public struct Information: Sendable, Hashable {
        public var modelfile: String?

        public var parameters: String?

        public var license: String?

        public var licenses: [String]?

        public var modified: IETF.RFC.`3339`.DateTime?

        public var details: Details?

        public var template: String?

        public var renderer: String?

        public var parser: String?

        public var origin: String?

        public var capabilities: [String]?

        public var information: IETF.RFC.`8259`.Value?

        public var thinking: Thinking?

        public init(
            modelfile: String? = nil,
            parameters: String? = nil,
            license: String? = nil,
            licenses: [String]? = nil,
            modified: IETF.RFC.`3339`.DateTime? = nil,
            details: Details? = nil,
            template: String? = nil,
            renderer: String? = nil,
            parser: String? = nil,
            origin: String? = nil,
            capabilities: [String]? = nil,
            information: IETF.RFC.`8259`.Value? = nil,
            thinking: Thinking? = nil
        ) {
            self.modelfile = modelfile
            self.parameters = parameters
            self.license = license
            self.licenses = licenses
            self.modified = modified
            self.details = details
            self.template = template
            self.renderer = renderer
            self.parser = parser
            self.origin = origin
            self.capabilities = capabilities
            self.information = information
            self.thinking = thinking
        }
    }
}

extension Ollama.Model.Information: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "response")
        self.modelfile = try fields.string("modelfile")
        self.parameters = try fields.string("parameters")
        self.license = try fields.string("license")
        self.licenses = try fields.strings("licenses")
        self.modified = try fields.date("modified_at")
        self.details = try fields.document("details", of: Ollama.Model.Details.self)
        self.template = try fields.string("template")
        self.renderer = try fields.string("renderer")
        self.parser = try fields.string("parser")
        self.origin = try fields.string("template_source")
        self.capabilities = try fields.strings("capabilities")
        self.information = fields["model_info"]
        self.thinking = try fields.document("thinking", of: Ollama.Model.Thinking.self)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("modelfile", string: modelfile)
        fields.set("parameters", string: parameters)
        fields.set("license", string: license)
        fields.set("licenses", strings: licenses)
        fields.set("modified_at", date: modified)
        fields.set("details", details?.json)
        fields.set("template", string: template)
        fields.set("renderer", string: renderer)
        fields.set("parser", string: parser)
        fields.set("template_source", string: origin)
        fields.set("capabilities", strings: capabilities)
        fields.set("model_info", information)
        fields.set("thinking", thinking?.json)
        return fields.value
    }
}
