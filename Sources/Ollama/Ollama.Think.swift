import IETF_RFC_8259

extension Ollama {
    public enum Think: Sendable, Hashable {
        case enabled

        case disabled

        case level(String)
    }
}

extension Ollama.Think {
    init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        if let flag = json.bool {
            self = flag ? .enabled : .disabled
        } else if let level = json.string {
            self = .level(level)
        } else {
            throw .mismatch("think")
        }
    }

    var json: IETF.RFC.`8259`.Value {
        switch self {
        case .enabled: true

        case .disabled: false

        case .level(let level): .string(level)
        }
    }
}
