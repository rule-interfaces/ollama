public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Push: Push.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Push.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension Ollama.API.Api.Push: HTTP.Interface {}

extension Ollama.API.Api.Push.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/push"
        HTTP.Body.json(Ollama.API.Api.Push.Request.Create.self)
    }
}

extension Ollama.API.Api.Push {
    public enum Request {}
}

extension Ollama.API.Api.Push.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var stream: Bool
        public var insecure: Bool?

        public init(model: String, stream: Bool, insecure: Bool? = nil) {
            self.model = model
            self.stream = stream
            self.insecure = insecure
        }
    }
}
