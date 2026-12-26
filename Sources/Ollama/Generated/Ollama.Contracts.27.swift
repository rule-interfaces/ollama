public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebSearch: WebSearch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OllamaContracts.API.Api.WebSearch.Request.Create) async throws(Ollama.Failure) -> Ollama.WebSearchResponse
        }
    }
}

extension OllamaContracts.API.Api.WebSearch: HTTP.Interface {}

extension OllamaContracts.API.Api.WebSearch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/web_search"
        HTTP.Body.json(OllamaContracts.API.Api.WebSearch.Request.Create.self)
        HTTP.Target.Origin("https://ollama.com")
    }
}

extension OllamaContracts.API.Api.WebSearch {
    public enum Request {}
}

extension OllamaContracts.API.Api.WebSearch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var maxResults: Int64?

        public init(query: String, maxResults: Int64? = nil) {
            self.query = query
            self.maxResults = maxResults
        }
    }
}
