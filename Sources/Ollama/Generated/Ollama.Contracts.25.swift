public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: OllamaContracts.API.Api.Delete.Request.Delete) async throws(Ollama.Failure)
        }
    }
}

extension OllamaContracts.API.Api.Delete: HTTP.Interface {}

extension OllamaContracts.API.Api.Delete.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/delete"
        HTTP.Body.json(OllamaContracts.API.Api.Delete.Request.Delete.self)
    }
}

extension OllamaContracts.API.Api.Delete {
    public enum Request {}
}

extension OllamaContracts.API.Api.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}
