public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var type: String?
        public var content: Ollama.OpenAIResponsesInputMessage.Content?

        public init(role: String, type: String? = nil, content: Ollama.OpenAIResponsesInputMessage.Content? = nil) {
            self.role = role
            self.type = type
            self.content = content
        }
    }
}

extension Ollama.OpenAIResponsesInputMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([JSON])
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(JSON.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
