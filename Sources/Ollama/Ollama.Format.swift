public import IETF_RFC_8259

extension Ollama {
    public enum Format: Sendable, Hashable {
        case json

        case schema(IETF.RFC.`8259`.Value)
    }
}

extension Ollama.Format {
    init(value: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        if value.string == "json" {
            self = .json
        } else if value.object != nil {
            self = .schema(value)
        } else {
            throw .mismatch("format")
        }
    }

    var value: IETF.RFC.`8259`.Value {
        switch self {
        case .json: "json"

        case .schema(let schema): schema
        }
    }
}
