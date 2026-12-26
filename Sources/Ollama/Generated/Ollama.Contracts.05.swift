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

extension OllamaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.V1.Responses.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAIResponsesStreamEvent, Ollama.Failure>
            func create(_ request: OllamaContracts.API.V1.Responses.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAIResponsesResponse
        }
    }
}

extension OllamaContracts.API.V1.Responses: HTTP.Interface {}

extension OllamaContracts.API.V1.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Body.json(OllamaContracts.API.V1.Responses.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.V1.Responses.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.OpenAIResponsesStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OllamaContracts.API.V1.Responses.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension OllamaContracts.API.V1.Responses {
    public enum Request {}
}

extension OllamaContracts.API.V1.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OllamaContracts.API.V1.Responses.Request.Create.Input?
        public var instructions: String?
        public var tools: [OllamaContracts.API.V1.Responses.Request.Create.Tools]?
        public var truncation: OllamaContracts.API.V1.Responses.Request.Create.Truncation?
        public var maxOutputTokens: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var reasoning: OllamaContracts.API.V1.Responses.Request.Create.Reasoning?
        public var think: Bool?
        public var text: OllamaContracts.API.V1.Responses.Request.Create.Text?

        public init(
            model: String,
            input: OllamaContracts.API.V1.Responses.Request.Create.Input? = nil,
            instructions: String? = nil,
            tools: [OllamaContracts.API.V1.Responses.Request.Create.Tools]? = nil,
            truncation: OllamaContracts.API.V1.Responses.Request.Create.Truncation? = nil,
            maxOutputTokens: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            reasoning: OllamaContracts.API.V1.Responses.Request.Create.Reasoning? = nil,
            think: Bool? = nil,
            text: OllamaContracts.API.V1.Responses.Request.Create.Text? = nil
        ) {
            self.model = model
            self.input = input
            self.instructions = instructions
            self.tools = tools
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

extension OllamaContracts.API.V1.Responses.Request.Create.Input.List {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function_call") { return .openAiResponsesFunctionCall(try Ollama.OpenAIResponsesFunctionCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") { return .openAiResponsesFunctionCallOutput(try Ollama.OpenAIResponsesFunctionCallOutput.coder.parse(json: json)) }
                if json.isObject && Ollama.has(json, ["role"]) { return .openAiResponsesInputMessage(try Ollama.OpenAIResponsesInputMessage.coder.parse(json: json)) }
                if json.isObject && Ollama.has(json, ["type"]) { return .otherInputItem(try OllamaContracts.API.V1.Responses.Request.Create.Input.List.OtherInputItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openAiResponsesInputMessage(let value): try Ollama.OpenAIResponsesInputMessage.coder.json(value)
                case .openAiResponsesFunctionCall(let value): try Ollama.OpenAIResponsesFunctionCall.coder.json(value)
                case .openAiResponsesFunctionCallOutput(let value): try Ollama.OpenAIResponsesFunctionCallOutput.coder.json(value)
                case .otherInputItem(let value): try OllamaContracts.API.V1.Responses.Request.Create.Input.List.OtherInputItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create.Input.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherInputItem: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create.Input {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OllamaContracts.API.V1.Responses.Request.Create.Input.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OllamaContracts.API.V1.Responses.Request.Create.Input.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create.Input {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case openAiResponsesInputMessage(Ollama.OpenAIResponsesInputMessage)
        indirect case openAiResponsesFunctionCall(Ollama.OpenAIResponsesFunctionCall)
        indirect case openAiResponsesFunctionCallOutput(Ollama.OpenAIResponsesFunctionCallOutput)
        indirect case otherInputItem(OllamaContracts.API.V1.Responses.Request.Create.Input.List.OtherInputItem)
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create.Text {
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

extension OllamaContracts.API.V1.Responses.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OllamaContracts.API.V1.Responses.Request.Create.Input.List])
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create {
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

extension OllamaContracts.API.V1.Responses.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OllamaContracts.API.V1.Responses.Request.Create {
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

extension OllamaContracts.API.V1.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OllamaContracts.API.V1.Responses.Request.Create.Text.Format?

        public init(format: OllamaContracts.API.V1.Responses.Request.Create.Text.Format? = nil) {
            self.format = format
        }
    }
}
