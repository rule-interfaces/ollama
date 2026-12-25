public import IETF_RFC_3339
public import IETF_RFC_8259
import Product_Macro

extension Ollama.Model {
    @Memberwise
    public struct Information: Sendable, Hashable {
        public var modelfile: String? = nil

        public var parameters: String? = nil

        public var license: String? = nil

        public var licenses: [String]? = nil

        public var modified: IETF.RFC.`3339`.DateTime? = nil

        public var details: Details? = nil

        public var template: String? = nil

        public var renderer: String? = nil

        public var parser: String? = nil

        public var origin: String? = nil

        public var capabilities: [String]? = nil

        public var information: IETF.RFC.`8259`.Value? = nil

        public var thinking: Thinking? = nil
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
