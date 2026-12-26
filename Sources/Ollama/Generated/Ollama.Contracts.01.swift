public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Systemone: Systemone.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OllamaContracts.API.V1.Systemone.Request.Create) async throws(Ollama.Failure) -> Ollama.SystemOneResponse
        }
    }
}

extension OllamaContracts.API.V1.Systemone: HTTP.Interface {}

extension OllamaContracts.API.V1.Systemone.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/systemone"
        HTTP.Body.json(OllamaContracts.API.V1.Systemone.Request.Create.self)
    }
}

extension OllamaContracts.API.V1.Systemone {
    public enum Request {}
}

extension OllamaContracts.API.V1.Systemone.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var state: Ollama.SystemOneContent
        public var questions: [String: OllamaContracts.API.V1.Systemone.Request.Create.Questions]
        public var images: [IETF.RFC.`4648`.Base64.Bytes]?
        public var keepAlive: OllamaContracts.API.V1.Systemone.Request.Create.KeepAlive?

        public init(
            model: String,
            state: Ollama.SystemOneContent,
            questions: [String: OllamaContracts.API.V1.Systemone.Request.Create.Questions],
            images: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
            keepAlive: OllamaContracts.API.V1.Systemone.Request.Create.KeepAlive? = nil
        ) {
            self.model = model
            self.state = state
            self.questions = questions
            self.images = images
            self.keepAlive = keepAlive
        }
    }
}

extension OllamaContracts.API.V1.Systemone.Request.Create.Questions {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .systemOneChoiceQuestion(try Ollama.SystemOneChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .systemOneScoreQuestion(try Ollama.SystemOneScoreQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noul") { return .systemOneNoulQuestion(try Ollama.SystemOneNoulQuestion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .systemOneChoiceQuestion(let value): try Ollama.SystemOneChoiceQuestion.coder.json(value)
                case .systemOneNoulQuestion(let value): try Ollama.SystemOneNoulQuestion.coder.json(value)
                case .systemOneScoreQuestion(let value): try Ollama.SystemOneScoreQuestion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Systemone.Request.Create.KeepAlive {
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

extension OllamaContracts.API.V1.Systemone.Request.Create {
    public enum Questions: Hashable, Sendable, JSON.Coded {
        indirect case systemOneChoiceQuestion(Ollama.SystemOneChoiceQuestion)
        indirect case systemOneNoulQuestion(Ollama.SystemOneNoulQuestion)
        indirect case systemOneScoreQuestion(Ollama.SystemOneScoreQuestion)
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Systemone.Request.Create {
    public enum KeepAlive: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}
