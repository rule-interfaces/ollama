public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Generate.Request.Create) async throws(Ollama.Failure) -> Ollama.GenerateResponse
        }
    }
}

extension Ollama.API.Api.Generate: HTTP.Interface {}

extension Ollama.API.Api.Generate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/generate"
        HTTP.Body.json(Ollama.API.Api.Generate.Request.Create.self)
    }
}

extension Ollama.API.Api.Generate {
    public enum Request {}
}

extension Ollama.API.Api.Generate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var stream: Bool
        public var prompt: String?
        public var suffix: String?
        public var images: [String]?
        public var format: Ollama.API.Api.Generate.Request.Create.Format?
        public var system: String?
        public var think: Ollama.ThinkValue?
        public var raw: Bool?
        public var keepAlive: Ollama.API.Api.Generate.Request.Create.KeepAlive?
        public var options: Ollama.ModelOptions?
        public var logprobs: Bool?
        public var topLogprobs: Int64?

        public init(
            model: String,
            stream: Bool,
            prompt: String? = nil,
            suffix: String? = nil,
            images: [String]? = nil,
            format: Ollama.API.Api.Generate.Request.Create.Format? = nil,
            system: String? = nil,
            think: Ollama.ThinkValue? = nil,
            raw: Bool? = nil,
            keepAlive: Ollama.API.Api.Generate.Request.Create.KeepAlive? = nil,
            options: Ollama.ModelOptions? = nil,
            logprobs: Bool? = nil,
            topLogprobs: Int64? = nil
        ) {
            self.model = model
            self.stream = stream
            self.prompt = prompt
            self.suffix = suffix
            self.images = images
            self.format = format
            self.system = system
            self.think = think
            self.raw = raw
            self.keepAlive = keepAlive
            self.options = options
            self.logprobs = logprobs
            self.topLogprobs = topLogprobs
        }
    }
}

extension Ollama.API.Api.Generate.Request.Create {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .object(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.API.Api.Generate.Request.Create {
    public enum KeepAlive: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
