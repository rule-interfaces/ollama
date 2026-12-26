public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Stream
public import Ollama_Types

extension Ollama.Path.V1.Audio {
    public struct Translations: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1.Audio {
    public var translations: Ollama.Path.V1.Audio.Translations { .init(contract: contract) }
}

extension Ollama.Path.V1.Audio.Translations {
    public func create(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        prompt: String? = nil,
        responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil,
        toLanguage: String? = nil
    ) async throws(Ollama.Failure) -> OllamaContracts.API.V1.Audio.Translations.Reply.Create {
        try await self.contract.v1.audio.translations.create(
            OllamaContracts.API.V1.Audio.Translations.Request.Create(
                file: file,
                model: model,
                language: language,
                prompt: prompt,
                responseFormat: responseFormat,
                temperature: temperature,
                toLanguage: toLanguage
            )
        )
    }

    public func createStream(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        prompt: String? = nil,
        responseFormat: OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil,
        toLanguage: String? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.OpenAITranscriptionStreamEvent, Ollama.Failure> {
        try await self.contract.v1.audio.translations.createStream(
            OllamaContracts.API.V1.Audio.Translations.Request.Create(
                file: file,
                model: model,
                language: language,
                prompt: prompt,
                responseFormat: responseFormat,
                temperature: temperature,
                toLanguage: toLanguage
            )
        )
    }
}
