public import IETF_RFC_8259

extension Ollama.Model {
    public struct Details: Sendable, Hashable {
        public var parent: String?

        public var format: String?

        public var family: String?

        public var families: [String]?

        public var parameterSize: String?

        public var quantizationLevel: String?

        public init(
            parent: String? = nil,
            format: String? = nil,
            family: String? = nil,
            families: [String]? = nil,
            parameterSize: String? = nil,
            quantizationLevel: String? = nil
        ) {
            self.parent = parent
            self.format = format
            self.family = family
            self.families = families
            self.parameterSize = parameterSize
            self.quantizationLevel = quantizationLevel
        }
    }
}

extension Ollama.Model.Details: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "details")
        self.parent = try fields.string("parent_model")
        self.format = try fields.string("format")
        self.family = try fields.string("family")
        self.families = try fields.strings("families")
        self.parameterSize = try fields.string("parameter_size")
        self.quantizationLevel = try fields.string("quantization_level")
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("parent_model", string: parent)
        fields.set("format", string: format)
        fields.set("family", string: family)
        fields.set("families", strings: families)
        fields.set("parameter_size", string: parameterSize)
        fields.set("quantization_level", string: quantizationLevel)
        return fields.value
    }
}
