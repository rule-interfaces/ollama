public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ps: Ps.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ollama.Failure) -> Ollama.PsResponse
        }
    }
}

extension Ollama.API.Api.Ps: HTTP.Interface {}

extension Ollama.API.Api.Ps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/ps"
    }
}
