public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Copy.Request.Create) async throws(Ollama.Failure) -> Ollama.StatusResponse
        }
    }
}

extension Ollama.API.Api.Copy: HTTP.Interface {}

extension Ollama.API.Api.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/copy"
        HTTP.Body.json(Ollama.API.Api.Copy.Request.Create.self)
    }
}

extension Ollama.API.Api.Copy {
    public enum Request {}
}

extension Ollama.API.Api.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var destination: String

        public init(source: String, destination: String) {
            self.source = source
            self.destination = destination
        }
    }
}
