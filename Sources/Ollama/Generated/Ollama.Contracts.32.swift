public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: Ollama.API.V1 { get }
            var api: Ollama.API.Api { get }
        }
    }
}

extension Ollama.API: HTTP.Interface {}
