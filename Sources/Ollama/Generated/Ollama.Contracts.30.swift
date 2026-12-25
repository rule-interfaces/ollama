public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balance: Balance.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Ollama.Failure) -> Ollama.BalanceResponse
        }
    }
}

extension Ollama.API.Api.Balance: HTTP.Interface {}

extension Ollama.API.Api.Balance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/balance"
        HTTP.Target.Origin("https://ollama.com")
    }
}
