public import IETF_RFC_8259

extension Ollama {
    public struct Error: Swift.Error, Sendable, Hashable {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Ollama.Error: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "error")
        let error = try fields.required("error")
        if let message = error.string {
            self.message = message
        } else {
            let detail = try Ollama.Decode.Fields(error, "error")
            self.message = try detail.the("message", detail.string)
        }
    }

    public var json: IETF.RFC.`8259`.Value {
        ["error": .string(message)]
    }
}
