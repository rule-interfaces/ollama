public import IETF_RFC_8259
import Product_Macro

extension Ollama.Model {
    @Memberwise
    public struct Details: Sendable, Hashable {
        public var parent: String? = nil

        public var format: String? = nil

        public var family: String? = nil

        public var families: [String]? = nil

        public var parameterSize: String? = nil

        public var quantizationLevel: String? = nil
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
