import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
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
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ headers: OllamaContracts.API.V1.Messages.Request.CreateHeaders,
                _ request: OllamaContracts.API.V1.Messages.Request.Create
            ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.AnthropicMessagesStreamEvent, Ollama.Failure>
            func create(
                _ headers: OllamaContracts.API.V1.Messages.Request.CreateHeaders,
                _ request: OllamaContracts.API.V1.Messages.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.AnthropicMessagesResponse
        }
    }
}

extension OllamaContracts.API.V1.Messages: HTTP.Interface {}

extension OllamaContracts.API.V1.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/messages"
        HTTP.Header.record(OllamaContracts.API.V1.Messages.Request.CreateHeaders.self)
        HTTP.Body.json(OllamaContracts.API.V1.Messages.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.V1.Messages.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.AnthropicMessagesStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/messages"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(OllamaContracts.API.V1.Messages.Request.CreateHeaders.self)
        HTTP.Body.json(OllamaContracts.API.V1.Messages.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["message_stop"])) }
}

extension OllamaContracts.API.V1.Messages {
    public enum Request {}
}

extension OllamaContracts.API.V1.Messages.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var anthropicVersion: String?

        public init(anthropicVersion: String? = nil) {
            self.anthropicVersion = anthropicVersion
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var maxTokens: Int64
        public var messages: [OllamaContracts.API.V1.Messages.Request.Create.Messages]
        public var system: OllamaContracts.API.V1.Messages.Request.Create.System?
        public var temperature: Double?
        public var topP: Double?
        public var topK: Int64?
        public var stopSequences: [String]?
        public var tools: [OllamaContracts.API.V1.Messages.Request.Create.Tools]?
        public var thinking: OllamaContracts.API.V1.Messages.Request.Create.Thinking?
        public var outputConfig: OllamaContracts.API.V1.Messages.Request.Create.OutputConfig?

        public init(
            model: String,
            maxTokens: Int64,
            messages: [OllamaContracts.API.V1.Messages.Request.Create.Messages],
            system: OllamaContracts.API.V1.Messages.Request.Create.System? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            topK: Int64? = nil,
            stopSequences: [String]? = nil,
            tools: [OllamaContracts.API.V1.Messages.Request.Create.Tools]? = nil,
            thinking: OllamaContracts.API.V1.Messages.Request.Create.Thinking? = nil,
            outputConfig: OllamaContracts.API.V1.Messages.Request.Create.OutputConfig? = nil
        ) {
            self.model = model
            self.maxTokens = maxTokens
            self.messages = messages
            self.system = system
            self.temperature = temperature
            self.topP = topP
            self.topK = topK
            self.stopSequences = stopSequences
            self.tools = tools
            self.thinking = thinking
            self.outputConfig = outputConfig
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.CreateHeaders {
    public static var names: [String] { ["anthropic-version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(anthropicVersion: values.anthropicVersion)
    }

    public var values: Values { .init(anthropicVersion: anthropicVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OllamaContracts.API.V1.Messages.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("anthropic-version")
        public var anthropicVersion: String?

        public init(anthropicVersion: String? = nil) {
            self.anthropicVersion = anthropicVersion
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Messages.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Messages.Content {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Ollama.AnthropicMessageInputBlock.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Ollama.AnthropicMessageInputBlock.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Messages {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Messages {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Ollama.AnthropicMessageInputBlock])
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.System.List.TypeValue {
    public var description: String { rawValue }
}

extension OllamaContracts.API.V1.Messages.Request.Create.System.List {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.System {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OllamaContracts.API.V1.Messages.Request.Create.System.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OllamaContracts.API.V1.Messages.Request.Create.System.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.System {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let type: OllamaContracts.API.V1.Messages.Request.Create.System.List.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OllamaContracts.API.V1.Messages.Request.Create.System.List.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Thinking.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "adaptive": .adaptive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .adaptive: "adaptive"
        case .other(let value): value
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create.Thinking {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case adaptive
        case other(String)
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: OllamaContracts.API.V1.Messages.Request.Create.Messages.Role
        public var content: OllamaContracts.API.V1.Messages.Request.Create.Messages.Content

        public init(role: OllamaContracts.API.V1.Messages.Request.Create.Messages.Role, content: OllamaContracts.API.V1.Messages.Request.Create.Messages.Content) {
            self.role = role
            self.content = content
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create {
    public enum System: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OllamaContracts.API.V1.Messages.Request.Create.System.List])
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String?
        public var description: String?
        public var inputSchema: JSON?
        public var deferLoading: Bool?

        public init(name: String, type: String? = nil, description: String? = nil, inputSchema: JSON? = nil, deferLoading: Bool? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.inputSchema = inputSchema
            self.deferLoading = deferLoading
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thinking: Hashable, Sendable, JSON.Coded {
        public var type: OllamaContracts.API.V1.Messages.Request.Create.Thinking.TypeValue?
        public var budgetTokens: Int64?

        public init(type: OllamaContracts.API.V1.Messages.Request.Create.Thinking.TypeValue? = nil, budgetTokens: Int64? = nil) {
            self.type = type
            self.budgetTokens = budgetTokens
        }
    }
}

extension OllamaContracts.API.V1.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputConfig: Hashable, Sendable, JSON.Coded {
        public var effort: String?

        public init(effort: String? = nil) {
            self.effort = effort
        }
    }
}
