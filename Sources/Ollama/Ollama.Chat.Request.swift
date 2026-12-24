public import IETF_RFC_8259

extension Ollama.Chat {
    public struct Request: Sendable, Hashable {
        public var model: String

        public var messages: [Message]

        public var tools: [Ollama.Tool]?

        public var format: Ollama.Format?

        public var options: Ollama.Options?

        public var think: Ollama.Think?

        public var keepAlive: Ollama.Retention?

        public init(
            model: String,
            messages: [Message],
            tools: [Ollama.Tool]? = nil,
            format: Ollama.Format? = nil,
            think: Ollama.Think? = nil,
            keepAlive: Ollama.Retention? = nil,
            options: Ollama.Options? = nil
        ) {
            self.model = model
            self.messages = messages
            self.tools = tools
            self.format = format
            self.options = options
            self.think = think
            self.keepAlive = keepAlive
        }
    }
}

extension Ollama.Chat.Request: Ollama.Streamable {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "request")
        self.model = try fields.the("model", fields.string)
        self.messages = try fields.list("messages", of: Ollama.Chat.Message.self) ?? []
        self.tools = try fields.list("tools", of: Ollama.Tool.self)
        if let value = fields["format"] { self.format = try .init(value: value) } else { self.format = nil }
        self.options = try fields.document("options", of: Ollama.Options.self)
        if let value = fields["think"] { self.think = try .init(json: value) } else { self.think = nil }
        if let value = fields["keep_alive"] { self.keepAlive = try .init(json: value) } else { self.keepAlive = nil }
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("messages", list: messages)
        fields.set("tools", list: tools)
        fields.set("format", format?.value)
        fields.set("options", options?.json)
        fields.set("think", think?.json)
        fields.set("keep_alive", keepAlive?.json)
        return fields.value
    }
}
