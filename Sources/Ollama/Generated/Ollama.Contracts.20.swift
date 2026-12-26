public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.Api.Create.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.StatusEvent, Ollama.Failure>
            func create(_ request: OllamaContracts.API.Api.Create.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension OllamaContracts.API.Api.Create: HTTP.Interface {}

extension OllamaContracts.API.Api.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/create"
        HTTP.Body.json(OllamaContracts.API.Api.Create.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.Api.Create.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.StatusEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/create"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.json(OllamaContracts.API.Api.Create.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines, end: .part("status", ["success"])) }
}

extension OllamaContracts.API.Api.Create {
    public enum Request {}
}

extension OllamaContracts.API.Api.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var from: String?
        public var template: String?
        public var renderer: String?
        public var parser: String?
        public var files: [String: String]?
        public var draftFiles: [String: String]?
        public var license: OllamaContracts.API.Api.Create.Request.Create.License?
        public var system: String?
        public var parameters: JSON?
        public var messages: [Ollama.ChatMessage]?
        public var quantize: String?
        public var draftQuantize: String?
        public var requires: String?
        public var capabilities: [String]?

        public init(
            model: String,
            from: String? = nil,
            template: String? = nil,
            renderer: String? = nil,
            parser: String? = nil,
            files: [String: String]? = nil,
            draftFiles: [String: String]? = nil,
            license: OllamaContracts.API.Api.Create.Request.Create.License? = nil,
            system: String? = nil,
            parameters: JSON? = nil,
            messages: [Ollama.ChatMessage]? = nil,
            quantize: String? = nil,
            draftQuantize: String? = nil,
            requires: String? = nil,
            capabilities: [String]? = nil
        ) {
            self.model = model
            self.from = from
            self.template = template
            self.renderer = renderer
            self.parser = parser
            self.files = files
            self.draftFiles = draftFiles
            self.license = license
            self.system = system
            self.parameters = parameters
            self.messages = messages
            self.quantize = quantize
            self.draftQuantize = draftQuantize
            self.requires = requires
            self.capabilities = capabilities
        }
    }
}

extension OllamaContracts.API.Api.Create.Request.Create.License {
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

extension OllamaContracts.API.Api.Create.Request.Create {
    public enum License: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
