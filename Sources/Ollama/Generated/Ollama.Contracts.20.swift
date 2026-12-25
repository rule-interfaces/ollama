public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Create.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension Ollama.API.Api.Create: HTTP.Interface {}

extension Ollama.API.Api.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/create"
        HTTP.Body.json(Ollama.API.Api.Create.Request.Create.self)
    }
}

extension Ollama.API.Api.Create {
    public enum Request {}
}

extension Ollama.API.Api.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var stream: Bool
        public var from: String?
        public var template: String?
        public var renderer: String?
        public var parser: String?
        public var files: [String: String]?
        public var draftFiles: [String: String]?
        public var license: Ollama.API.Api.Create.Request.Create.License?
        public var system: String?
        public var parameters: JSON?
        public var messages: [Ollama.ChatMessage]?
        public var quantize: String?
        public var draftQuantize: String?
        public var requires: String?
        public var capabilities: [String]?

        public init(
            model: String,
            stream: Bool,
            from: String? = nil,
            template: String? = nil,
            renderer: String? = nil,
            parser: String? = nil,
            files: [String: String]? = nil,
            draftFiles: [String: String]? = nil,
            license: Ollama.API.Api.Create.Request.Create.License? = nil,
            system: String? = nil,
            parameters: JSON? = nil,
            messages: [Ollama.ChatMessage]? = nil,
            quantize: String? = nil,
            draftQuantize: String? = nil,
            requires: String? = nil,
            capabilities: [String]? = nil
        ) {
            self.model = model
            self.stream = stream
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

extension Ollama.API.Api.Create.Request.Create {
    public enum License: Hashable, Sendable, JSON.Coded {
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
