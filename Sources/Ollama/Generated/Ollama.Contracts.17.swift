public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ollama.Failure) -> Ollama.ListResponse
        }
    }
}

extension OllamaContracts.API.Api.Tags: HTTP.Interface {}

extension OllamaContracts.API.Api.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tags"
    }
}
