public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessageInputBlock: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String?
        public var source: Ollama.AnthropicMessageInputBlock.Source?
        public var id: String?
        public var name: String?
        public var input: JSON?
        public var toolUseId: String?
        public var content: Ollama.AnthropicMessageInputBlock.Content?
        public var isError: Bool?
        public var thinking: String?
        public var signature: String?

        public init(
            type: String,
            text: String? = nil,
            source: Ollama.AnthropicMessageInputBlock.Source? = nil,
            id: String? = nil,
            name: String? = nil,
            input: JSON? = nil,
            toolUseId: String? = nil,
            content: Ollama.AnthropicMessageInputBlock.Content? = nil,
            isError: Bool? = nil,
            thinking: String? = nil,
            signature: String? = nil
        ) {
            self.type = type
            self.text = text
            self.source = source
            self.id = id
            self.name = name
            self.input = input
            self.toolUseId = toolUseId
            self.content = content
            self.isError = isError
            self.thinking = thinking
            self.signature = signature
        }
    }
}

extension Ollama.AnthropicMessageInputBlock.Source.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.AnthropicMessageInputBlock.Source {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension Ollama.AnthropicMessageInputBlock.Content {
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

extension Ollama.AnthropicMessageInputBlock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.AnthropicMessageInputBlock.Source.TypeValue
        public var mediaType: String
        public var data: IETF.RFC.`4648`.Base64.Bytes

        public init(mediaType: String, data: IETF.RFC.`4648`.Base64.Bytes) {
            self.mediaType = mediaType
            self.data = data
            self.type = .base64
        }

        private init(type: Ollama.AnthropicMessageInputBlock.Source.TypeValue, mediaType: String, data: IETF.RFC.`4648`.Base64.Bytes) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension Ollama.AnthropicMessageInputBlock {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([JSON])
        case other(JSON)
    }
}
