import IETF_RFC_8259

extension Ollama {
    public enum Retention: Sendable, Hashable {
        case duration(String)

        case seconds(Int)
    }
}

extension Ollama.Retention {
    init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        if let duration = json.string {
            self = .duration(duration)
        } else if let seconds = json.number?.int {
            self = .seconds(seconds)
        } else {
            throw .mismatch("keep_alive")
        }
    }

    var json: IETF.RFC.`8259`.Value {
        switch self {
        case .duration(let duration): .string(duration)

        case .seconds(let seconds): .number(.init(seconds))
        }
    }
}
