public import IETF_RFC_8259

extension Ollama.Model {
    public struct Removal: Sendable, Hashable {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension Ollama.Model.Removal: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
    }

    public var json: IETF.RFC.`8259`.Value {
        ["model": .string(model)]
    }
}
