public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON

extension Ollama.API.V1.Audio {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.V1.Audio.Translations.Request.Create) async throws(Ollama.Failure) -> Ollama.API.V1.Audio.Translations.Reply.Create
        }
    }
}

extension Ollama.API.V1.Audio.Translations: HTTP.Interface {}

extension Ollama.API.V1.Audio.Translations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/translations"
        HTTP.Body.multipart(Ollama.API.V1.Audio.Translations.Request.Create.self)
    }
}

extension Ollama.API.V1.Audio.Translations {
    public enum Request {}
}

extension Ollama.API.V1.Audio.Translations.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var model: String
        public var language: String?
        public var prompt: String?
        public var responseFormat: Ollama.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var stream: Bool?
        public var toLanguage: String?

        public init(
            file: HTTP.Body.Multipart.File,
            model: String,
            language: String? = nil,
            prompt: String? = nil,
            responseFormat: Ollama.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            stream: Bool? = nil,
            toLanguage: String? = nil
        ) {
            self.file = file
            self.model = model
            self.language = language
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
            self.stream = stream
            self.toLanguage = toLanguage
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let file = files["file"]?.first else { return nil }
            self.init(
                file: file,
                model: values.model,
                language: values.language,
                prompt: values.prompt,
                responseFormat: values.responseFormat,
                temperature: values.temperature,
                stream: values.stream,
                toLanguage: values.toLanguage
            )
        }

        public var values: Values { .init(model: model, language: language, prompt: prompt, responseFormat: responseFormat, temperature: temperature, stream: stream, toLanguage: toLanguage) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["file"] = [file]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var model: String
            public var language: String?
            public var prompt: String?
            public var responseFormat: Ollama.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat?
            public var temperature: Double?
            public var stream: Bool?
            public var toLanguage: String?

            public init(
                model: String,
                language: String? = nil,
                prompt: String? = nil,
                responseFormat: Ollama.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
                temperature: Double? = nil,
                stream: Bool? = nil,
                toLanguage: String? = nil
            ) {
                self.model = model
                self.language = language
                self.prompt = prompt
                self.responseFormat = responseFormat
                self.temperature = temperature
                self.stream = stream
                self.toLanguage = toLanguage
            }
        }
    }
}

extension Ollama.API.V1.Audio.Translations {
    public enum Reply {}
}

extension Ollama.API.V1.Audio.Translations.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case openAIAudioTextResponse(Ollama.OpenAIAudioTextResponse)
        indirect case openAIAudioVerboseTextResponse(Ollama.OpenAIAudioVerboseTextResponse)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Ollama.has(json, ["task", "duration", "text"]) { return .openAIAudioVerboseTextResponse(try Ollama.OpenAIAudioVerboseTextResponse.coder.parse(json: json)) }
                    if json.isObject && Ollama.has(json, ["text"]) { return .openAIAudioTextResponse(try Ollama.OpenAIAudioTextResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .openAIAudioTextResponse(let value): try Ollama.OpenAIAudioTextResponse.coder.json(value)
                    case .openAIAudioVerboseTextResponse(let value): try Ollama.OpenAIAudioVerboseTextResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.API.V1.Audio.Translations.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded {
        case json
        case text
        case verboseJson = "verbose_json"
    }
}
