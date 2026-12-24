public import IETF_RFC_3339
public import IETF_RFC_8259

extension Ollama.Generate {
    public struct Response: Sendable, Hashable {
        public var model: String

        public var created: IETF.RFC.`3339`.DateTime?

        public var response: String

        public var thinking: String?

        public var done: Bool

        public var reason: Ollama.Reason?

        public var usage: Ollama.Usage

        public init(
            model: String,
            created: IETF.RFC.`3339`.DateTime? = nil,
            response: String,
            thinking: String? = nil,
            done: Bool,
            reason: Ollama.Reason? = nil,
            usage: Ollama.Usage = .init()
        ) {
            self.model = model
            self.created = created
            self.response = response
            self.thinking = thinking
            self.done = done
            self.reason = reason
            self.usage = usage
        }
    }
}

extension Ollama.Generate.Response: Ollama.Chunk {
    public var ends: Bool { done }

    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "response")
        self.model = try fields.the("model", fields.string)
        self.created = try fields.date("created_at")
        self.response = try fields.string("response") ?? ""
        self.thinking = try fields.string("thinking")
        self.done = try fields.the("done", fields.bool)
        self.reason = try fields.string("done_reason").map(Ollama.Reason.init)
        self.usage = try .init(fields)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("created_at", date: created)
        fields.set("response", string: response)
        fields.set("thinking", string: thinking)
        fields.set("done", flag: done)
        fields.set("done_reason", string: reason?.text)
        usage.write(into: &fields)
        return fields.value
    }
}
