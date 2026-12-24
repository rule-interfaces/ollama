public import IETF_RFC_8259

extension Ollama {
    public protocol Document: Sendable {
        init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error)

        var json: IETF.RFC.`8259`.Value { get }
    }
}

extension Ollama.Document {
    public init(bytes: [UInt8]) throws(Ollama.Decode.Error) {
        let json = try Ollama.Decode.parse(bytes.span)
        try self.init(json: json)
    }

    public var bytes: [UInt8] { IETF.RFC.`8259`.Encode.encode(json) }
}
