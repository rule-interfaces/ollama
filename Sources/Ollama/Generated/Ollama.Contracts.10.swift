public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ollama_Types

extension OllamaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Ollama.Failure) -> Ollama.OpenAIModelList
            func get(model: String) async throws(Ollama.Failure) -> Ollama.OpenAIModel
        }
    }
}

extension OllamaContracts.API.V1.Models: HTTP.Interface {}

extension OllamaContracts.API.V1.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
    }
}

extension OllamaContracts.API.V1.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/models"
        \.model
    }
}
