public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Show: Show.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.Show.Request.Create) async throws(Ollama.Failure) -> Ollama.ShowResponse
        }
    }
}

extension Ollama.API.Api.Show: HTTP.Interface {}

extension Ollama.API.Api.Show.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/show"
        HTTP.Body.json(Ollama.API.Api.Show.Request.Create.self)
    }
}

extension Ollama.API.Api.Show {
    public enum Request {}
}

extension Ollama.API.Api.Show.Request {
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
