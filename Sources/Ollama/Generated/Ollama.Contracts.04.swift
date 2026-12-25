public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.V1.Completions.Request.Create) async throws(Ollama.Failure) -> Ollama.OpenAITextCompletionResponse
        }
    }
}

extension Ollama.API.V1.Completions: HTTP.Interface {}

extension Ollama.API.V1.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Body.json(Ollama.API.V1.Completions.Request.Create.self)
    }
}

extension Ollama.API.V1.Completions {
    public enum Request {}
}

extension Ollama.API.V1.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var prompt: String
        public var stream: Bool?
        public var streamOptions: Ollama.API.V1.Completions.Request.Create.StreamOptions?
        public var maxTokens: Int64?
        public var seed: Int64?
        public var stop: Ollama.API.V1.Completions.Request.Create.Stop?
        public var temperature: Double?
        public var topP: Double?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var suffix: String?
        public var logprobs: Int64?

        public init(
            model: String,
            prompt: String,
            stream: Bool? = nil,
            streamOptions: Ollama.API.V1.Completions.Request.Create.StreamOptions? = nil,
            maxTokens: Int64? = nil,
            seed: Int64? = nil,
            stop: Ollama.API.V1.Completions.Request.Create.Stop? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            frequencyPenalty: Double? = nil,
            presencePenalty: Double? = nil,
            suffix: String? = nil,
            logprobs: Int64? = nil
        ) {
            self.model = model
            self.prompt = prompt
            self.stream = stream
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

extension Ollama.API.V1.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?

        public init(includeUsage: Bool? = nil) {
            self.includeUsage = includeUsage
        }
    }
}

extension Ollama.API.V1.Completions.Request.Create {
    public enum Stop: Hashable, Sendable, JSON.Coded {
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
