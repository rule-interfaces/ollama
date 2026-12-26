public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1.Audio {
    public struct Transcriptions: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1.Audio {
    public var transcriptions: Ollama.Path.V1.Audio.Transcriptions { .init(contract: contract) }
}

extension Ollama.Path.V1.Audio.Transcriptions {
    public func create(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        prompt: String? = nil,
        responseFormat: OllamaContracts.API.V1.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil
    ) async throws(Ollama.Failure) -> OllamaContracts.API.V1.Audio.Transcriptions.Reply.Create {
        try await self.contract.v1.audio.transcriptions.create(
            OllamaContracts.API.V1.Audio.Transcriptions.Request.Create(file: file, model: model, language: language, prompt: prompt, responseFormat: responseFormat, temperature: temperature)
        )
    }

    public func createStream(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        prompt: String? = nil,
        responseFormat: OllamaContracts.API.V1.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAITranscriptionStreamEvent, Ollama.Failure> {
        try await self.contract.v1.audio.transcriptions.createStream(
            OllamaContracts.API.V1.Audio.Transcriptions.Request.Create(file: file, model: model, language: language, prompt: prompt, responseFormat: responseFormat, temperature: temperature)
        )
    }
}
