public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_4648

extension Ollama.Path {
    public struct V1: Sendable {
        let contract: Ollama.API
        public var systemone: Ollama.Path.V1.Systemone { .init(contract: contract) }
        public var chat: Ollama.Path.V1.Chat { .init(contract: contract) }
        public var completions: Ollama.Path.V1.Completions { .init(contract: contract) }
        public var responses: Ollama.Path.V1.Responses { .init(contract: contract) }
        public var audio: Ollama.Path.V1.Audio { .init(contract: contract) }
        public var models: Ollama.Path.V1.Models { .init(contract: contract) }
        public var embeddings: Ollama.Path.V1.Embeddings { .init(contract: contract) }
        public var messages: Ollama.Path.V1.Messages { .init(contract: contract) }
        public func model(_ model: String) -> Ollama.Path.V1.Model { .init(contract: contract, model: model) }

        public struct Systemone: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                state: Ollama.SystemOneContent,
                questions: [String: Ollama.API.V1.Systemone.Request.Create.Questions],
                images: [IETF.RFC.`4648`.Base64.Bytes]? = nil,
                keepAlive: Ollama.API.V1.Systemone.Request.Create.KeepAlive? = nil
            ) async throws(Ollama.Failure) -> Ollama.SystemOneResponse {
                try await self.contract.v1.systemone.create(Ollama.API.V1.Systemone.Request.Create(model: model, state: state, questions: questions, images: images, keepAlive: keepAlive))
            }
        }

        public struct Chat: Sendable {
            let contract: Ollama.API
            public var completions: Ollama.Path.V1.Chat.Completions { .init(contract: contract) }

            public struct Completions: Sendable {
                let contract: Ollama.API
                public func create(
                    model: String,
                    messages: [Ollama.API.V1.Chat.Completions.Request.Create.Messages],
                    stream: Bool? = nil,
                    streamOptions: Ollama.API.V1.Chat.Completions.Request.Create.StreamOptions? = nil,
                    maxTokens: Int64? = nil,
                    seed: Int64? = nil,
                    stop: Ollama.API.V1.Chat.Completions.Request.Create.Stop? = nil,
                    temperature: Double? = nil,
                    topP: Double? = nil,
                    frequencyPenalty: Double? = nil,
                    presencePenalty: Double? = nil,
                    maxCompletionTokens: Int64? = nil,
                    responseFormat: Ollama.API.V1.Chat.Completions.Request.Create.ResponseFormat? = nil,
                    tools: [Ollama.API.V1.Chat.Completions.Request.Create.Tools]? = nil,
                    reasoningEffort: String? = nil,
                    reasoning: Ollama.API.V1.Chat.Completions.Request.Create.Reasoning? = nil,
                    logprobs: Bool? = nil,
                    topLogprobs: Int64? = nil
                ) async throws(Ollama.Failure) -> Ollama.OpenAIChatCompletionResponse {
                    try await self.contract.v1.chat.completions.create(
                        Ollama.API.V1.Chat.Completions.Request.Create(
                            model: model,
                            messages: messages,
                            stream: stream,
                            streamOptions: streamOptions,
                            maxTokens: maxTokens,
                            seed: seed,
                            stop: stop,
                            temperature: temperature,
                            topP: topP,
                            frequencyPenalty: frequencyPenalty,
                            presencePenalty: presencePenalty,
                            maxCompletionTokens: maxCompletionTokens,
                            responseFormat: responseFormat,
                            tools: tools,
                            reasoningEffort: reasoningEffort,
                            reasoning: reasoning,
                            logprobs: logprobs,
                            topLogprobs: topLogprobs
                        )
                    )
                }
            }
        }

        public struct Completions: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                prompt: String,
                stream: Bool? = nil,
                streamOptions: Ollama.API.V1.Completions.Request.Create.StreamOptions? = nil,
                maxTokens: Int64? = nil,
                seed: Int64? = nil,
                stop: Ollama.API.V1.Completions.Request.Create.Stop? = nil,
                temperature: Double? = nil,
                topP: Double? = nil,
                frequencyPenalty: Double? = nil,
                presencePenalty: Double? = nil,
                suffix: String? = nil,
                logprobs: Int64? = nil
            ) async throws(Ollama.Failure) -> Ollama.OpenAITextCompletionResponse {
                try await self.contract.v1.completions.create(
                    Ollama.API.V1.Completions.Request.Create(
                        model: model,
                        prompt: prompt,
                        stream: stream,
                        streamOptions: streamOptions,
                        maxTokens: maxTokens,
                        seed: seed,
                        stop: stop,
                        temperature: temperature,
                        topP: topP,
                        frequencyPenalty: frequencyPenalty,
                        presencePenalty: presencePenalty,
                        suffix: suffix,
                        logprobs: logprobs
                    )
                )
            }
        }

        public struct Responses: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                input: Ollama.API.V1.Responses.Request.Create.Input? = nil,
                instructions: String? = nil,
                tools: [Ollama.API.V1.Responses.Request.Create.Tools]? = nil,
                stream: Bool? = nil,
                truncation: Ollama.API.V1.Responses.Request.Create.Truncation? = nil,
                maxOutputTokens: Int64? = nil,
                temperature: Double? = nil,
                topP: Double? = nil,
                reasoning: Ollama.API.V1.Responses.Request.Create.Reasoning? = nil,
                think: Bool? = nil,
                text: Ollama.API.V1.Responses.Request.Create.Text? = nil
            ) async throws(Ollama.Failure) -> Ollama.OpenAIResponsesResponse {
                try await self.contract.v1.responses.create(
                    Ollama.API.V1.Responses.Request.Create(
                        model: model,
                        input: input,
                        instructions: instructions,
                        tools: tools,
                        stream: stream,
                        truncation: truncation,
                        maxOutputTokens: maxOutputTokens,
                        temperature: temperature,
                        topP: topP,
                        reasoning: reasoning,
                        think: think,
                        text: text
                    )
                )
            }
        }

        public struct Audio: Sendable {
            let contract: Ollama.API
            public var speech: Ollama.Path.V1.Audio.Speech { .init(contract: contract) }
            public var transcriptions: Ollama.Path.V1.Audio.Transcriptions { .init(contract: contract) }
            public var translations: Ollama.Path.V1.Audio.Translations { .init(contract: contract) }

            public struct Speech: Sendable {
                let contract: Ollama.API
                public func create(
                    model: String,
                    input: String,
                    voice: String? = nil,
                    responseFormat: Ollama.API.V1.Audio.Speech.Request.Create.ResponseFormat? = nil,
                    speed: Double? = nil,
                    streamFormat: String? = nil
                ) async throws(Ollama.Failure) -> [Byte] {
                    try await self.contract.v1.audio.speech.create(
                        Ollama.API.V1.Audio.Speech.Request.Create(model: model, input: input, voice: voice, responseFormat: responseFormat, speed: speed, streamFormat: streamFormat)
                    )
                }
            }

            public struct Transcriptions: Sendable {
                let contract: Ollama.API
                public func create(
                    file: HTTP.Body.Multipart.File,
                    model: String,
                    language: String? = nil,
                    prompt: String? = nil,
                    responseFormat: Ollama.API.V1.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
                    temperature: Double? = nil,
                    stream: Bool? = nil
                ) async throws(Ollama.Failure) -> Ollama.API.V1.Audio.Transcriptions.Reply.Create {
                    try await self.contract.v1.audio.transcriptions.create(
                        Ollama.API.V1.Audio.Transcriptions.Request.Create(
                            file: file,
                            model: model,
                            language: language,
                            prompt: prompt,
                            responseFormat: responseFormat,
                            temperature: temperature,
                            stream: stream
                        )
                    )
                }
            }

            public struct Translations: Sendable {
                let contract: Ollama.API
                public func create(
                    file: HTTP.Body.Multipart.File,
                    model: String,
                    language: String? = nil,
                    prompt: String? = nil,
                    responseFormat: Ollama.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
                    temperature: Double? = nil,
                    stream: Bool? = nil,
                    toLanguage: String? = nil
                ) async throws(Ollama.Failure) -> Ollama.API.V1.Audio.Translations.Reply.Create {
                    try await self.contract.v1.audio.translations.create(
                        Ollama.API.V1.Audio.Translations.Request.Create(
                            file: file,
                            model: model,
                            language: language,
                            prompt: prompt,
                            responseFormat: responseFormat,
                            temperature: temperature,
                            stream: stream,
                            toLanguage: toLanguage
                        )
                    )
                }
            }
        }

        public struct Models: Sendable {
            let contract: Ollama.API
            public func list() async throws(Ollama.Failure) -> Ollama.OpenAIModelList { try await self.contract.v1.models.list() }
        }

        public struct Embeddings: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                input: Ollama.API.V1.Embeddings.Request.Create.Input,
                encodingFormat: Ollama.API.V1.Embeddings.Request.Create.EncodingFormat? = nil,
                dimensions: Int64? = nil
            ) async throws(Ollama.Failure) -> Ollama.OpenAIEmbeddingList {
                try await self.contract.v1.embeddings.create(Ollama.API.V1.Embeddings.Request.Create(model: model, input: input, encodingFormat: encodingFormat, dimensions: dimensions))
            }
        }

        public struct Messages: Sendable {
            let contract: Ollama.API
            public func create(
                _ headers: Ollama.API.V1.Messages.Request.CreateHeaders,
                _ request: Ollama.API.V1.Messages.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.AnthropicMessagesResponse { try await self.contract.v1.messages.create(headers, request) }
        }

        public struct Model: Sendable {
            let contract: Ollama.API
            let model: String
            public func get() async throws(Ollama.Failure) -> Ollama.OpenAIModel { try await self.contract.v1.models.get(model: self.model) }
        }
    }
}
