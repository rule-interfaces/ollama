public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OllamaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: OllamaContracts.API.V1 { get }
            var api: OllamaContracts.API.Api { get }
        }
    }
}

extension OllamaContracts.API: HTTP.Interface {}
