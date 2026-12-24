public import IETF_RFC_8259

extension Ollama.Model.Pull {
    public struct Request: Sendable, Hashable {
        public var model: String

        public var insecure: Bool?

        public init(model: String, insecure: Bool? = nil) {
            self.model = model
            self.insecure = insecure
        }
    }
}

extension Ollama.Model.Pull.Request: Ollama.Streamable {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
        self.insecure = try fields.bool("insecure")
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("insecure", flag: insecure)
        return fields.value
    }
}
