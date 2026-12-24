public import IETF_RFC_8259

extension Ollama.Chat {
    public struct Message: Sendable, Hashable {
        public var role: Role

        public var content: String

        public var thinking: String?

        public var images: [String]?

        public var calls: [Ollama.Tool.Call]?

        public var tool: String?

        public init(
            role: Role,
            content: String,
            thinking: String? = nil,
            images: [String]? = nil,
            calls: [Ollama.Tool.Call]? = nil,
            tool: String? = nil
        ) {
            self.role = role
            self.content = content
            self.thinking = thinking
            self.images = images
            self.calls = calls
            self.tool = tool
        }
    }
}

extension Ollama.Chat.Message: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "message")
        guard let role = Role(rawValue: try fields.the("role", fields.string)) else { throw .mismatch("role") }
        self.role = role
        self.content = try fields.string("content") ?? ""
        self.thinking = try fields.string("thinking")
        self.images = try fields.strings("images")
        self.calls = try fields.list("tool_calls", of: Ollama.Tool.Call.self)
        self.tool = try fields.string("tool_name")
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("role", string: role.rawValue)
        fields.set("content", string: content)
        fields.set("thinking", string: thinking)
        fields.set("images", strings: images)
        fields.set("tool_calls", list: calls)
        fields.set("tool_name", string: tool)
        return fields.value
    }
}
