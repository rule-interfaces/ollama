public import IETF_RFC_3339
public import IETF_RFC_8259

extension Ollama.Chat {
    public struct Response: Sendable, Hashable {
        public var model: String

        public var created: IETF.RFC.`3339`.DateTime?

        public var message: Message?

        public var done: Bool

        public var reason: Ollama.Reason?

        public var usage: Ollama.Usage

        public init(
            model: String,
            created: IETF.RFC.`3339`.DateTime? = nil,
            message: Message? = nil,
            done: Bool,
            reason: Ollama.Reason? = nil,
            usage: Ollama.Usage = .init()
        ) {
            self.model = model
            self.created = created
            self.message = message
            self.done = done
            self.reason = reason
            self.usage = usage
        }
    }
}

extension Ollama.Chat.Response: Ollama.Chunk {
    public var ends: Bool { done }

    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "response")
        self.model = try fields.the("model", fields.string)
        self.created = try fields.date("created_at")
        self.message = try fields.document("message", of: Ollama.Chat.Message.self)
        self.done = try fields.the("done", fields.bool)
        self.reason = try fields.string("done_reason").map(Ollama.Reason.init)
        self.usage = try .init(fields)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("model", string: model)
        fields.set("created_at", date: created)
        fields.set("message", message?.json)
        fields.set("done", flag: done)
        fields.set("done_reason", string: reason?.text)
        usage.write(into: &fields)
        return fields.value
    }
}
