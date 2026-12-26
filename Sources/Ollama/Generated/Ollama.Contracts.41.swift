public import Byte
public import Ollama_Types

extension Ollama.Path.V1.Audio {
    public struct Speech: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1.Audio {
    public var speech: Ollama.Path.V1.Audio.Speech { .init(contract: contract) }
}

extension Ollama.Path.V1.Audio.Speech {
    public func create(
        model: String,
        input: String,
        voice: String? = nil,
        responseFormat: OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat? = nil,
        speed: Double? = nil
    ) async throws(Ollama.Failure) -> [Byte] {
        try await self.contract.v1.audio.speech.create(OllamaContracts.API.V1.Audio.Speech.Request.Create(model: model, input: input, voice: voice, responseFormat: responseFormat, speed: speed))
    }
}
