public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.V1.Audio {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speech: Speech.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.V1.Audio.Speech.Request.Create) async throws(Ollama.Failure) -> [Byte]
        }
    }
}

extension Ollama.API.V1.Audio.Speech: HTTP.Interface {}

extension Ollama.API.V1.Audio.Speech.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/speech"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/wav"))
        HTTP.Body.json(Ollama.API.V1.Audio.Speech.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Ollama.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "wav"), or: Ollama.Failure.refusal)
    }
}

extension Ollama.API.V1.Audio.Speech {
    public enum Request {}
}

extension Ollama.API.V1.Audio.Speech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: String
        public var voice: String?
        public var responseFormat: Ollama.API.V1.Audio.Speech.Request.Create.ResponseFormat?
        public var speed: Double?
        public var streamFormat: String?

        public init(
            model: String,
            input: String,
            voice: String? = nil,
            responseFormat: Ollama.API.V1.Audio.Speech.Request.Create.ResponseFormat? = nil,
            speed: Double? = nil,
            streamFormat: String? = nil
        ) {
            self.model = model
            self.input = input
            self.voice = voice
            self.responseFormat = responseFormat
            self.speed = speed
            self.streamFormat = streamFormat
        }
    }
}

extension Ollama.API.V1.Audio.Speech.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case wav
        case pcm
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "wav": .wav
                case "pcm": .pcm
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .wav: "wav"
            case .pcm: "pcm"
            case .other(let value): value
            }
        }
    }
}
