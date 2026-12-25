public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.V1.Responses.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAIResponsesResponse
        }
    }
}

extension Ollama.API.V1.Responses: HTTP.Interface {}

extension Ollama.API.V1.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Body.json(Ollama.API.V1.Responses.Request.Create.self)
    }
}

extension Ollama.API.V1.Responses {
    public enum Request {}
}

extension Ollama.API.V1.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: Ollama.API.V1.Responses.Request.Create.Input?
        public var instructions: String?
        public var tools: [Ollama.API.V1.Responses.Request.Create.Tools]?
        public var stream: Bool?
        public var truncation: Ollama.API.V1.Responses.Request.Create.Truncation?
        public var maxOutputTokens: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var reasoning: Ollama.API.V1.Responses.Request.Create.Reasoning?
        public var think: Bool?
        public var text: Ollama.API.V1.Responses.Request.Create.Text?

        public init(
            model: String,
            input: Ollama.API.V1.Responses.Request.Create.Input? = nil,
            instructions: String? = nil,
            tools: [Ollama.API.V1.Responses.Request.Create.Tools]? = nil,
            stream: Bool? = nil,
            truncation: Ollama.API.V1.Responses.Request.Create.Truncation? = nil,
            maxOutputTokens: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            reasoning: Ollama.API.V1.Responses.Request.Create.Reasoning? = nil,
            think: Bool? = nil,
            text: Ollama.API.V1.Responses.Request.Create.Text? = nil
        ) {
            self.model = model
            self.input = input
            self.instructions = instructions
            self.tools = tools
            self.stream = stream
            self.truncation = truncation
            self.maxOutputTokens = maxOutputTokens
            self.temperature = temperature
            self.topP = topP
            self.reasoning = reasoning
            self.think = think
            self.text = text
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create.Input.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create.Input {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case openAIResponsesInputMessage(Ollama.OpenAIResponsesInputMessage)
        indirect case openAIResponsesFunctionCall(Ollama.OpenAIResponsesFunctionCall)
        indirect case openAIResponsesFunctionCallOutput(Ollama.OpenAIResponsesFunctionCallOutput)
        indirect case object(Ollama.API.V1.Responses.Request.Create.Input.List.Object)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function_call") { return .openAIResponsesFunctionCall(try Ollama.OpenAIResponsesFunctionCall.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function_call_output") {
                        return .openAIResponsesFunctionCallOutput(try Ollama.OpenAIResponsesFunctionCallOutput.coder.parse(json: json))
                    }
                    if json.isObject && Ollama.has(json, ["role"]) { return .openAIResponsesInputMessage(try Ollama.OpenAIResponsesInputMessage.coder.parse(json: json)) }
                    if json.isObject && Ollama.has(json, ["type"]) { return .object(try Ollama.API.V1.Responses.Request.Create.Input.List.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .openAIResponsesInputMessage(let value): try Ollama.OpenAIResponsesInputMessage.coder.json(value)
                    case .openAIResponsesFunctionCall(let value): try Ollama.OpenAIResponsesFunctionCall.coder.json(value)
                    case .openAIResponsesFunctionCallOutput(let value): try Ollama.OpenAIResponsesFunctionCallOutput.coder.json(value)
                    case .object(let value): try Ollama.API.V1.Responses.Request.Create.Input.List.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create.Text {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Format: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var schema: JSON?
        public var strict: Bool?

        public init(type: String? = nil, name: String? = nil, schema: JSON? = nil, strict: Bool? = nil) {
            self.type = type
            self.name = name
            self.schema = schema
            self.strict = strict
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Ollama.API.V1.Responses.Request.Create.Input.List])
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(Ollama.API.V1.Responses.Request.Create.Input.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(Ollama.API.V1.Responses.Request.Create.Input.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String?
        public var description: String?
        public var parameters: JSON?

        public init(type: String, name: String? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var effort: String?
        public var summary: String?

        public init(effort: String? = nil, summary: String? = nil) {
            self.effort = effort
            self.summary = summary
        }
    }
}

extension Ollama.API.V1.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: Ollama.API.V1.Responses.Request.Create.Text.Format?

        public init(format: Ollama.API.V1.Responses.Request.Create.Text.Format? = nil) {
            self.format = format
        }
    }
}
