public import IETF_RFC_4648
public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Systemone: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var systemone: Ollama.Path.V1.Systemone { .init(contract: contract) }
}

extension Ollama.Path.V1.Systemone {
    public func create(
        model: String,
        state: Ollama.SystemOneContent,
        questions: [String: OllamaContracts.API.V1.Systemone.Request.Create.Questions],
        images: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
        keepAlive: OllamaContracts.API.V1.Systemone.Request.Create.KeepAlive? = nil
    ) async throws(Ollama.Failure) -> Ollama.SystemOneResponse {
        try await self.contract.v1.systemone.create(OllamaContracts.API.V1.Systemone.Request.Create(model: model, state: state, questions: questions, images: images, keepAlive: keepAlive))
    }
}
