public import IETF_RFC_8259

extension Ollama.Model {
    public struct List: Sendable, Hashable {
        public var models: [Summary]

        public init(models: [Summary]) {
            self.models = models
        }
    }
}

extension Ollama.Model.List: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "response")
        self.models = try fields.list("models", of: Ollama.Model.Summary.self) ?? []
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("models", list: models)
        return fields.value
    }
}
