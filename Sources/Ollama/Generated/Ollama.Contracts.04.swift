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
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.V1.Completions.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAITextCompletionChunk, Ollama.Failure>
            func create(_ request: OllamaContracts.API.V1.Completions.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAITextCompletionResponse
        }
    }
}

extension OllamaContracts.API.V1.Completions: HTTP.Interface {}

extension OllamaContracts.API.V1.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Body.json(OllamaContracts.API.V1.Completions.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.V1.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.OpenAITextCompletionChunk

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OllamaContracts.API.V1.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension OllamaContracts.API.V1.Completions {
    public enum Request {}
}

extension OllamaContracts.API.V1.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var prompt: String
        public var streamOptions: OllamaContracts.API.V1.Completions.Request.Create.StreamOptions?
        public var maxTokens: Int64?
        public var seed: Int64?
        public var stop: OllamaContracts.API.V1.Completions.Request.Create.Stop?
        public var temperature: Double?
        public var topP: Double?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var suffix: String?
        public var logprobs: Int64?

        public init(
            model: String,
            prompt: String,
            streamOptions: OllamaContracts.API.V1.Completions.Request.Create.StreamOptions? = nil,
            maxTokens: Int64? = nil,
            seed: Int64? = nil,
            stop: OllamaContracts.API.V1.Completions.Request.Create.Stop? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            frequencyPenalty: Double? = nil,
            presencePenalty: Double? = nil,
            suffix: String? = nil,
            logprobs: Int64? = nil
        ) {
            self.model = model
            self.prompt = prompt
            self.streamOptions = streamOptions
            self.maxTokens = maxTokens
            self.seed = seed
            self.stop = stop
            self.temperature = temperature
            self.topP = topP
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.suffix = suffix
            self.logprobs = logprobs
        }
    }
}

extension OllamaContracts.API.V1.Completions.Request.Create.Stop {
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

extension OllamaContracts.API.V1.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?

        public init(includeUsage: Bool? = nil) {
            self.includeUsage = includeUsage
        }
    }
}

extension OllamaContracts.API.V1.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
