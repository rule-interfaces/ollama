public import IETF_RFC_8259
import Product_Macro

extension Ollama.Chat {
    @Memberwise
    public struct Message: Sendable, Hashable {
        public var role: Role

        public var content: String

        public var thinking: String? = nil

        public var images: [String]? = nil

        public var calls: [Ollama.Tool.Call]? = nil

        public var tool: String? = nil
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
