public import IETF_RFC_8259

extension Ollama.Embed {
    public struct Response: Sendable, Hashable {
        public var model: String

        public var embeddings: [[Double]]

        public var usage: Ollama.Usage

        public init(model: String, embeddings: [[Double]], usage: Ollama.Usage = .init()) {
            self.model = model
            self.embeddings = embeddings
            self.usage = usage
        }
    }
}

extension Ollama.Embed.Response: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "response")
        self.model = try fields.the("model", fields.string)
        var embeddings: [[Double]] = []
        for row in try fields.the("embeddings", fields.array) {
            guard let values = row.array else { throw .mismatch("embeddings") }
            var vector: [Double] = []
            vector.reserveCapacity(values.count)
            for value in values {
                guard let number = value.number else { throw .mismatch("embeddings") }
                vector.append(number.double)
            }
            embeddings.append(vector)
        }
        self.embeddings = embeddings
        self.usage = try .init(fields)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        let rows = embeddings.map { row in
            IETF.RFC.`8259`.Value.array(.init(row.map { IETF.RFC.`8259`.Value(floatLiteral: $0) }))
        }
        fields.set("embeddings", .array(.init(rows)))
        usage.write(into: &fields)
        return fields.value
    }
}
