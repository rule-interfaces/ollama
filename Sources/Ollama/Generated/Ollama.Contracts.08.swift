public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import Ollama_Types

extension OllamaContracts.API.V1.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.V1.Audio.Translations.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAITranscriptionStreamEvent, Ollama.Failure>
            func create(_ request: OllamaContracts.API.V1.Audio.Translations.Request.Create) async throws(Ollama.Failure) -> OllamaContracts.API.V1.Audio.Translations.Reply.Create
        }
    }
}

extension OllamaContracts.API.V1.Audio.Translations: HTTP.Interface {}

extension OllamaContracts.API.V1.Audio.Translations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/translations"
        HTTP.Body.multipart(OllamaContracts.API.V1.Audio.Translations.Request.Create.self, marking: "stream", as: "false")
    }
}

extension OllamaContracts.API.V1.Audio.Translations.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.OpenAITranscriptionStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/translations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.multipart(OllamaContracts.API.V1.Audio.Translations.Request.Create.self, marking: "stream", as: "true")
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["transcript.text.done"])) }
}

extension OllamaContracts.API.V1.Audio.Translations {
    public enum Request {}
}

extension OllamaContracts.API.V1.Audio.Translations.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var model: String
        public var language: String?
        public var prompt: String?
        public var responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var toLanguage: String?

        public init(
            file: HTTP.Body.Multipart.File,
            model: String,
            language: String? = nil,
            prompt: String? = nil,
            responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            toLanguage: String? = nil
        ) {
            self.file = file
            self.model = model
            self.language = language
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
            self.toLanguage = toLanguage
        }
    }
}

extension OllamaContracts.API.V1.Audio.Translations {
    public enum Reply {}
}

extension OllamaContracts.API.V1.Audio.Translations.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case openAiAudioTextResponse(Ollama.OpenAIAudioTextResponse)
        indirect case openAiAudioVerboseTextResponse(Ollama.OpenAIAudioVerboseTextResponse)
        case other(JSON)
    }
}

extension OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat {
    public var description: String { rawValue }
}

extension OllamaContracts.API.V1.Audio.Translations.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case text
        case verboseJson = "verbose_json"
    }
}

extension OllamaContracts.API.V1.Audio.Translations.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(
            file: file,
            model: values.model,
            language: values.language,
            prompt: values.prompt,
            responseFormat: values.responseFormat,
            temperature: values.temperature,
            toLanguage: values.toLanguage
        )
    }

    public var values: Values { .init(model: model, language: language, prompt: prompt, responseFormat: responseFormat, temperature: temperature, toLanguage: toLanguage) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OllamaContracts.API.V1.Audio.Translations.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var model: String
        public var language: String?
        public var prompt: String?
        public var responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var toLanguage: String?

        public init(
            model: String,
            language: String? = nil,
            prompt: String? = nil,
            responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            toLanguage: String? = nil
        ) {
            self.model = model
            self.language = language
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
            self.toLanguage = toLanguage
        }
    }
}

extension OllamaContracts.API.V1.Audio.Translations.Reply.Create {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Ollama.has(json, ["task", "duration", "text"]) { return .openAiAudioVerboseTextResponse(try Ollama.OpenAIAudioVerboseTextResponse.coder.parse(json: json)) }
                if json.isObject && Ollama.has(json, ["text"]) { return .openAiAudioTextResponse(try Ollama.OpenAIAudioTextResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openAiAudioTextResponse(let value): try Ollama.OpenAIAudioTextResponse.coder.json(value)
                case .openAiAudioVerboseTextResponse(let value): try Ollama.OpenAIAudioVerboseTextResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
