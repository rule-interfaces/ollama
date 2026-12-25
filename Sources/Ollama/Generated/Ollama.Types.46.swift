public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thinking: Hashable, Sendable, JSON.Coded {
        public var values: [Ollama.Thinking.Values]
        public var `default`: Ollama.Thinking.Default

        public init(values: [Ollama.Thinking.Values], default: Ollama.Thinking.Default) {
            self.values = values
            self.`default` = `default`
        }
    }
}

extension Ollama.Thinking {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.Thinking {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .flag(let value): try Bool.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
