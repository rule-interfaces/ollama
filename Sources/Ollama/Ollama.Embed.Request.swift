public import Cardinal
public import IETF_RFC_8259

extension Ollama.Embed {
    public struct Request: Sendable, Hashable {
        public var model: String

        public var input: [String]

        public var truncate: Bool?

        public var dimensions: Cardinal?

        public var keepAlive: Ollama.Retention?

        public var options: Ollama.Options?

        public init(
            model: String,
            input: [String],
            truncate: Bool? = nil,
            dimensions: Cardinal? = nil,
            keepAlive: Ollama.Retention? = nil,
            options: Ollama.Options? = nil
        ) {
            self.model = model
            self.input = input
            self.truncate = truncate
            self.dimensions = dimensions
            self.keepAlive = keepAlive
            self.options = options
        }
    }
}

extension Ollama.Embed.Request: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
        if let single = fields["input"]?.string {
            self.input = [single]
        } else {
            self.input = try fields.the("input", fields.strings)
        }
        self.truncate = try fields.bool("truncate")
        self.dimensions = try fields.cardinal("dimensions")
        if let value = fields["keep_alive"] { self.keepAlive = try .init(json: value) } else { self.keepAlive = nil }
        self.options = try fields.document("options", of: Ollama.Options.self)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("input", strings: input)
        fields.set("truncate", flag: truncate)
        fields.set("dimensions", count: dimensions)
        fields.set("keep_alive", keepAlive?.json)
        fields.set("options", options?.json)
        return fields.value
    }
}
