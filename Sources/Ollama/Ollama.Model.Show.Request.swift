public import IETF_RFC_8259

extension Ollama.Model.Show {
    public struct Request: Sendable, Hashable {
        public var model: String

        public var verbose: Bool?

        public init(model: String, verbose: Bool? = nil) {
            self.model = model
            self.verbose = verbose
        }
    }
}

extension Ollama.Model.Show.Request: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
        self.verbose = try fields.bool("verbose")
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("verbose", flag: verbose)
        return fields.value
    }
}
