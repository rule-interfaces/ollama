public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIChatContentPart: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String?
        public var imageUrl: Ollama.OpenAIChatContentPart.ImageUrl?
        public var inputAudio: Ollama.OpenAIChatContentPart.InputAudio?

        public init(type: String, text: String? = nil, imageUrl: Ollama.OpenAIChatContentPart.ImageUrl? = nil, inputAudio: Ollama.OpenAIChatContentPart.InputAudio? = nil) {
            self.type = type
            self.text = text
            self.imageUrl = imageUrl
            self.inputAudio = inputAudio
        }
    }
}

extension Ollama.OpenAIChatContentPart.ImageUrl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Ollama.OpenAIChatContentPart {
    public enum ImageUrl: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(Ollama.OpenAIChatContentPart.ImageUrl.Object)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Ollama.has(json, ["url"]) { return .object(try Ollama.OpenAIChatContentPart.ImageUrl.Object.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .object(let value): try Ollama.OpenAIChatContentPart.ImageUrl.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.OpenAIChatContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes

        public init(data: IETF.RFC.`4648`.Base64.Bytes) {
            self.data = data
        }
    }
}
