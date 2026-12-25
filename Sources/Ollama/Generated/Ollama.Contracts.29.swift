public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Ollama.API.Api.Usage.Request.GetQuery) async throws(Ollama.Failure) -> Ollama.UsageResponse
        }
    }
}

extension Ollama.API.Api.Usage: HTTP.Interface {}

extension Ollama.API.Api.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/usage"
        HTTP.Query.form(Ollama.API.Api.Usage.Request.GetQuery.self)
        HTTP.Target.Origin("https://ollama.com")
    }
}

extension Ollama.API.Api.Usage {
    public enum Request {}
}

extension Ollama.API.Api.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var range: Ollama.API.Api.Usage.Request.GetQuery.Range?
        public var scope: Ollama.API.Api.Usage.Request.GetQuery.Scope?
        public var groupBy: String?

        public init(range: Ollama.API.Api.Usage.Request.GetQuery.Range? = nil, scope: Ollama.API.Api.Usage.Request.GetQuery.Scope? = nil, groupBy: String? = nil) {
            self.range = range
            self.scope = scope
            self.groupBy = groupBy
        }
    }
}

extension Ollama.API.Api.Usage.Request.GetQuery {
    public enum Range: String, Hashable, Sendable, Form.Coded {
        case _24H = "24h"
        case _7D = "7d"
        case _30D = "30d"
    }
}

extension Ollama.API.Api.Usage.Request.GetQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded {
        case itself = "self"
        case team
    }
}
