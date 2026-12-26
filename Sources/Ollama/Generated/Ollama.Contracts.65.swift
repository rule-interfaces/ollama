public import Ollama_Types

extension Ollama.Path.Api {
    public struct Balance: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var balance: Ollama.Path.Api.Balance { .init(contract: contract) }
}

extension Ollama.Path.Api.Balance {
    public func get() async throws(Ollama.Failure) -> Ollama.BalanceResponse { try await self.contract.api.balance.get() }
}
