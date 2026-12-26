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

extension OllamaContracts.API.V1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.V1.Chat.Completions.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAIChatCompletionChunk, Ollama.Failure>
            func create(_ request: OllamaContracts.API.V1.Chat.Completions.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAIChatCompletionResponse
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions: HTTP.Interface {}

extension OllamaContracts.API.V1.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Body.json(OllamaContracts.API.V1.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.V1.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.OpenAIChatCompletionChunk

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OllamaContracts.API.V1.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension OllamaContracts.API.V1.Chat.Completions {
    public enum Request {}
}

extension OllamaContracts.API.V1.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var messages: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages]
        public var streamOptions: OllamaContracts.API.V1.Chat.Completions.Request.Create.StreamOptions?
        public var maxTokens: Int64?
        public var seed: Int64?
        public var stop: OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop?
        public var temperature: Double?
        public var topP: Double?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var maxCompletionTokens: Int64?
        public var responseFormat: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat?
        public var tools: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools]?
        public var reasoningEffort: String?
        public var reasoning: OllamaContracts.API.V1.Chat.Completions.Request.Create.Reasoning?
        public var logprobs: Bool?
        public var topLogprobs: Int64?

        public init(
            model: String,
            messages: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages],
            streamOptions: OllamaContracts.API.V1.Chat.Completions.Request.Create.StreamOptions? = nil,
            maxTokens: Int64? = nil,
            seed: Int64? = nil,
            stop: OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            frequencyPenalty: Double? = nil,
            presencePenalty: Double? = nil,
            maxCompletionTokens: Int64? = nil,
            responseFormat: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
            tools: [OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools]? = nil,
            reasoningEffort: String? = nil,
            reasoning: OllamaContracts.API.V1.Chat.Completions.Request.Create.Reasoning? = nil,
            logprobs: Bool? = nil,
            topLogprobs: Int64? = nil
        ) {
            self.model = model
            self.messages = messages
            self.streamOptions = streamOptions
            self.maxTokens = maxTokens
            self.seed = seed
            self.stop = stop
            self.temperature = temperature
            self.topP = topP
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.maxCompletionTokens = maxCompletionTokens
            self.responseFormat = responseFormat
            self.tools = tools
            self.reasoningEffort = reasoningEffort
            self.reasoning = reasoning
            self.logprobs = logprobs
            self.topLogprobs = topLogprobs
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop {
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

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages.Content {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Ollama.OpenAIChatContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Ollama.OpenAIChatContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Ollama.OpenAIChatContentPart])
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json_object": .jsonObject
            case "json_schema": .jsonSchema
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .jsonObject: "json_object"
        case .jsonSchema: "json_schema"
        case .other(let value): value
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case jsonObject
        case jsonSchema
        case other(String)
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonSchema: Hashable, Sendable, JSON.Coded {
        public var schema: JSON?

        public init(schema: JSON? = nil) {
            self.schema = schema
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools.TypeValue {
    public var description: String { rawValue }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?

        public init(includeUsage: Bool? = nil) {
            self.includeUsage = includeUsage
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages.Content?
        public var name: String?
        public var reasoning: String?
        public var toolCalls: [Ollama.OpenAIChatToolCall]?
        public var toolCallId: String?

        public init(
            role: String,
            content: OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages.Content? = nil,
            name: String? = nil,
            reasoning: String? = nil,
            toolCalls: [Ollama.OpenAIChatToolCall]? = nil,
            toolCallId: String? = nil
        ) {
            self.role = role
            self.content = content
            self.name = name
            self.reasoning = reasoning
            self.toolCalls = toolCalls
            self.toolCallId = toolCallId
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormat: Hashable, Sendable, JSON.Coded {
        public var type: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.TypeValue
        public var jsonSchema: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.JsonSchema?

        public init(
            type: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.TypeValue,
            jsonSchema: OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.JsonSchema? = nil
        ) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public let type: OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools.TypeValue
        public var function: Ollama.OpenAIGenerationFunction

        public init(function: Ollama.OpenAIGenerationFunction) {
            self.function = function
            self.type = .function
        }

        private init(type: OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools.TypeValue, function: Ollama.OpenAIGenerationFunction) {
            self.type = type
            self.function = function
        }
    }
}

extension OllamaContracts.API.V1.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var effort: String?

        public init(effort: String? = nil) {
            self.effort = effort
        }
    }
}
