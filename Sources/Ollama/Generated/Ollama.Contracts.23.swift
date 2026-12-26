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

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pull: Pull.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OllamaContracts.API.Api.Pull.Request.Create) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.StatusEvent, Ollama.Failure>
            func create(_ request: OllamaContracts.API.Api.Pull.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension OllamaContracts.API.Api.Pull: HTTP.Interface {}

extension OllamaContracts.API.Api.Pull.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/pull"
        HTTP.Body.json(OllamaContracts.API.Api.Pull.Request.Create.self, marking: "stream", as: false)
    }
}

extension OllamaContracts.API.Api.Pull.CreateStream: HTTP.Streaming {
    public typealias Part = Ollama.StatusEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/pull"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.json(OllamaContracts.API.Api.Pull.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines, end: .part("status", ["success"])) }
}

extension OllamaContracts.API.Api.Pull {
    public enum Request {}
}

extension OllamaContracts.API.Api.Pull.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var insecure: Bool?

        public init(model: String, insecure: Bool? = nil) {
            self.model = model
            self.insecure = insecure
        }
    }
}
