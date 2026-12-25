public import JSON

extension Ollama {
    public enum SystemOneContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .object(let value): try JSON.coder.json(value)
                    case .list(let value): try JSON.Array(JSON.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
