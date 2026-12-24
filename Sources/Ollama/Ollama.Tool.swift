public import IETF_RFC_8259

extension Ollama {
    public struct Tool: Sendable, Hashable {
        public var name: String

        public var description: String?

        public var parameters: IETF.RFC.`8259`.Value

        public init(name: String, description: String? = nil, parameters: IETF.RFC.`8259`.Value) {
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}

extension Ollama.Tool: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "tools")
        guard try fields.the("type", fields.string) == "function" else { throw .mismatch("type") }
        let function = try Ollama.Decode.Fields(fields.required("function"), "function")
        self.name = try function.the("name", function.string)
        self.description = try function.string("description")
        self.parameters = try function.required("parameters")
    }

    public var json: IETF.RFC.`8259`.Value {
        var function = Ollama.Encode.Fields()
        function.set("name", string: name)
        function.set("description", string: description)
        function.set("parameters", parameters)
        return ["type": "function", "function": function.value]
    }
}
