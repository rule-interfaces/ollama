public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.V1.Embeddings.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAIEmbeddingList
        }
    }
}

extension Ollama.API.V1.Embeddings: HTTP.Interface {}

extension Ollama.API.V1.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/embeddings"
        HTTP.Body.json(Ollama.API.V1.Embeddings.Request.Create.self)
    }
}

extension Ollama.API.V1.Embeddings {
    public enum Request {}
}

extension Ollama.API.V1.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: Ollama.API.V1.Embeddings.Request.Create.Input
        public var encodingFormat: Ollama.API.V1.Embeddings.Request.Create.EncodingFormat?
        public var dimensions: Int64?

        public init(model: String, input: Ollama.API.V1.Embeddings.Request.Create.Input, encodingFormat: Ollama.API.V1.Embeddings.Request.Create.EncodingFormat? = nil, dimensions: Int64? = nil) {
            self.model = model
            self.input = input
            self.encodingFormat = encodingFormat
            self.dimensions = dimensions
        }
    }
}

extension Ollama.API.V1.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.API.V1.Embeddings.Request.Create {
    public enum EncodingFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case float
        case base64
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "float": .float
                case "base64": .base64
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .float: "float"
            case .base64: "base64"
            case .other(let value): value
            }
        }
    }
}
