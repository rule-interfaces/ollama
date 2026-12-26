public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmbedValue: EmbedValue.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OllamaContracts.API.Api.EmbedValue.Request.Create) async throws(Ollama.Failure) -> Ollama.EmbedResponse
        }
    }
}

extension OllamaContracts.API.Api.EmbedValue: HTTP.Interface {}

extension OllamaContracts.API.Api.EmbedValue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/embed"
        HTTP.Body.json(OllamaContracts.API.Api.EmbedValue.Request.Create.self)
    }
}

extension OllamaContracts.API.Api.EmbedValue {
    public enum Request {}
}

extension OllamaContracts.API.Api.EmbedValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OllamaContracts.API.Api.EmbedValue.Request.Create.Input
        public var truncate: Bool?
        public var dimensions: Int64?
        public var keepAlive: String?
        public var options: Ollama.ModelOptions?

        public init(
            model: String,
            input: OllamaContracts.API.Api.EmbedValue.Request.Create.Input,
            truncate: Bool? = nil,
            dimensions: Int64? = nil,
            keepAlive: String? = nil,
            options: Ollama.ModelOptions? = nil
        ) {
            self.model = model
            self.input = input
            self.truncate = truncate
            self.dimensions = dimensions
            self.keepAlive = keepAlive
            self.options = options
        }
    }
}

extension OllamaContracts.API.Api.EmbedValue.Request.Create.Input {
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

extension OllamaContracts.API.Api.EmbedValue.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
