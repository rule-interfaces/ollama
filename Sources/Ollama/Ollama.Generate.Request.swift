public import IETF_RFC_8259
import Product_Macro

extension Ollama.Generate {
    @Memberwise
    public struct Request: Sendable, Hashable {
        public var model: String

        public var prompt: String? = nil

        public var suffix: String? = nil

        public var images: [String]? = nil

        public var format: Ollama.Format? = nil

        public var system: String? = nil

        public var think: Ollama.Think? = nil

        public var raw: Bool? = nil

        public var keepAlive: Ollama.Retention? = nil

        public var options: Ollama.Options? = nil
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
