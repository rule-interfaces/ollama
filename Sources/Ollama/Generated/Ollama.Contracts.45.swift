public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Embeddings: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var embeddings: Ollama.Path.V1.Embeddings { .init(contract: contract) }
}

extension Ollama.Path.V1.Embeddings {
    public func create(
        model: String,
        input: OllamaContracts.API.V1.Embeddings.Request.Create.Input,
        encodingFormat: OllamaContracts.API.V1.Embeddings.Request.Create.EncodingFormat? = nil,
        dimensions: Int64? = nil
    ) async throws(Ollama.Failure) -> Ollama.OpenAIEmbeddingList {
        try await self.contract.v1.embeddings.create(OllamaContracts.API.V1.Embeddings.Request.Create(model: model, input: input, encodingFormat: encodingFormat, dimensions: dimensions))
    }
}
