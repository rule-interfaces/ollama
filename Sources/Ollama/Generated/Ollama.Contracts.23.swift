public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pull: Pull.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Pull.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension Ollama.API.Api.Pull: HTTP.Interface {}

extension Ollama.API.Api.Pull.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/pull"
        HTTP.Body.json(Ollama.API.Api.Pull.Request.Create.self)
    }
}

extension Ollama.API.Api.Pull {
    public enum Request {}
}

extension Ollama.API.Api.Pull.Request {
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
