public import IETF_RFC_8259

extension Ollama.Model {
    public struct Thinking: Sendable, Hashable {
        public var values: [Ollama.Think]

        public var preset: Ollama.Think

        public init(values: [Ollama.Think], preset: Ollama.Think) {
            self.values = values
            self.preset = preset
        }
    }
}

extension Ollama.Model.Thinking: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "thinking")
        var values: [Ollama.Think] = []
        for value in try fields.the("values", fields.array) { values.append(try .init(json: value)) }
        self.values = values
        self.preset = try .init(json: fields.required("default"))
    }

    public var json: IETF.RFC.`8259`.Value {
        ["values": .array(.init(values.map(\.json))), "default": preset.json]
    }
}
