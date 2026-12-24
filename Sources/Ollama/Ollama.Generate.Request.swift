public import IETF_RFC_8259

extension Ollama.Generate {
    public struct Request: Sendable, Hashable {
        public var model: String

        public var prompt: String?

        public var suffix: String?

        public var images: [String]?

        public var format: Ollama.Format?

        public var system: String?

        public var think: Ollama.Think?

        public var raw: Bool?

        public var keepAlive: Ollama.Retention?

        public var options: Ollama.Options?

        public init(
            model: String,
            prompt: String? = nil,
            suffix: String? = nil,
            images: [String]? = nil,
            format: Ollama.Format? = nil,
            system: String? = nil,
            think: Ollama.Think? = nil,
            raw: Bool? = nil,
            keepAlive: Ollama.Retention? = nil,
            options: Ollama.Options? = nil
        ) {
            self.model = model
            self.prompt = prompt
            self.suffix = suffix
            self.images = images
            self.format = format
            self.system = system
            self.think = think
            self.raw = raw
            self.keepAlive = keepAlive
            self.options = options
        }
    }
}

extension Ollama.Generate.Request: Ollama.Streamable {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
        self.prompt = try fields.string("prompt")
        self.suffix = try fields.string("suffix")
        self.images = try fields.strings("images")
        if let value = fields["format"] { self.format = try .init(value: value) } else { self.format = nil }
        self.system = try fields.string("system")
        if let value = fields["think"] { self.think = try .init(json: value) } else { self.think = nil }
        self.raw = try fields.bool("raw")
        if let value = fields["keep_alive"] { self.keepAlive = try .init(json: value) } else { self.keepAlive = nil }
        self.options = try fields.document("options", of: Ollama.Options.self)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("prompt", string: prompt)
        fields.set("suffix", string: suffix)
        fields.set("images", strings: images)
        fields.set("format", format?.value)
        fields.set("system", string: system)
        fields.set("think", think?.json)
        fields.set("raw", flag: raw)
        fields.set("keep_alive", keepAlive?.json)
        fields.set("options", options?.json)
        return fields.value
    }
}
