public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: Ollama.API.Api.Delete.Request.Delete) async throws(Ollama.Failure)
        }
    }
}

extension Ollama.API.Api.Delete: HTTP.Interface {}

extension Ollama.API.Api.Delete.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/delete"
        HTTP.Body.json(Ollama.API.Api.Delete.Request.Delete.self)
    }
}

extension Ollama.API.Api.Delete {
    public enum Request {}
}

extension Ollama.API.Api.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}
