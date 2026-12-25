public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebFetch: WebFetch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Ollama.API.Api.WebFetch.Request.Create) async throws(Ollama.Failure) -> Ollama.WebFetchResponse
        }
    }
}

extension Ollama.API.Api.WebFetch: HTTP.Interface {}

extension Ollama.API.Api.WebFetch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/web_fetch"
        HTTP.Body.json(Ollama.API.Api.WebFetch.Request.Create.self)
        HTTP.Target.Origin("https://ollama.com")
    }
}

extension Ollama.API.Api.WebFetch {
    public enum Request {}
}

extension Ollama.API.Api.WebFetch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
