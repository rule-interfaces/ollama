public import Byte
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.V1.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speech: Speech.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OllamaContracts.API.V1.Audio.Speech.Request.Create) async throws(Ollama.Failure) -> [Byte]
        }
    }
}

extension OllamaContracts.API.V1.Audio.Speech: HTTP.Interface {}

extension OllamaContracts.API.V1.Audio.Speech.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/speech"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/wav"))
        HTTP.Body.json(OllamaContracts.API.V1.Audio.Speech.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Ollama.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "wav"), or: Ollama.Failure.refusal)
    }
}

extension OllamaContracts.API.V1.Audio.Speech {
    public enum Request {}
}

extension OllamaContracts.API.V1.Audio.Speech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: String
        @Absent(OllamaContracts.API.V1.Audio.Speech.Request.Create.StreamFormat.audio)
        public let streamFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.StreamFormat
        public var voice: String?
        public var responseFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat?
        public var speed: Double?

        public init(model: String, input: String, voice: String? = nil, responseFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat? = nil, speed: Double? = nil) {
            self.model = model
            self.input = input
            self.voice = voice
            self.responseFormat = responseFormat
            self.speed = speed
            self.streamFormat = .audio
        }

        private init(
            model: String,
            input: String,
            streamFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.StreamFormat,
            voice: String?,
            responseFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat?,
            speed: Double?
        ) {
            self.model = model
            self.input = input
            self.streamFormat = streamFormat
            self.voice = voice
            self.responseFormat = responseFormat
            self.speed = speed
        }
    }
}

extension OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "pcm": .pcm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .pcm: "pcm"
        case .other(let value): value
        }
    }
}

extension OllamaContracts.API.V1.Audio.Speech.Request.Create.StreamFormat {
    public var description: String { rawValue }
}

extension OllamaContracts.API.V1.Audio.Speech.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case pcm
        case other(String)
    }
}

extension OllamaContracts.API.V1.Audio.Speech.Request.Create {
    public enum StreamFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}
