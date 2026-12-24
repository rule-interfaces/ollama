public import IETF_RFC_8259

extension Ollama.Tool {
    public struct Call: Sendable, Hashable {
        public var id: String?

        public var name: String

        public var description: String?

        public var arguments: IETF.RFC.`8259`.Value

        public init(
            id: String? = nil,
            name: String,
            description: String? = nil,
            arguments: IETF.RFC.`8259`.Value
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.arguments = arguments
        }
    }
}

extension Ollama.Tool.Call: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "tool_calls")
        let function = try Ollama.Decode.Fields(fields.required("function"), "function")
        self.id = try fields.string("id")
        self.name = try function.the("name", function.string)
        self.description = try function.string("description")
        self.arguments = function["arguments"] ?? .object(.init())
    }

    public var json: IETF.RFC.`8259`.Value {
        var function = Ollama.Encode.Fields()
        function.set("name", string: name)
        function.set("description", string: description)
        function.set("arguments", arguments)
        var fields = Ollama.Encode.Fields()
        fields.set("id", string: id)
        fields.set("function", function.value)
        return fields.value
    }
}
