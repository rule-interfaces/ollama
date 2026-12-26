public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Show: Show.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OllamaContracts.API.Api.Show.Request.Create) async throws(Ollama.Failure) -> Ollama.ShowResponse
        }
    }
}

extension OllamaContracts.API.Api.Show: HTTP.Interface {}

extension OllamaContracts.API.Api.Show.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/show"
        HTTP.Body.json(OllamaContracts.API.Api.Show.Request.Create.self)
    }
}

extension OllamaContracts.API.Api.Show {
    public enum Request {}
}

extension OllamaContracts.API.Api.Show.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var verbose: Bool?

        public init(model: String, verbose: Bool? = nil) {
            self.model = model
            self.verbose = verbose
        }
    }
}
