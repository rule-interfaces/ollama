import HTTP
import HTTP_Router_Stream
public import Ollama

extension Ollama.API {
    public static func answering(
        chat: Ollama.ChatResponse? = nil,
        generate: Ollama.GenerateResponse? = nil,
        embed: Ollama.EmbedResponse? = nil,
        models: Ollama.ListResponse? = .init(models: []),
        information: Ollama.ShowResponse? = nil,
        status: Ollama.StatusResponse? = .init(status: "success"),
        version: Ollama.VersionResponse? = nil,
        chatEvents: [Ollama.ChatStreamEvent] = [],
        generateEvents: [Ollama.GenerateStreamEvent] = [],
        statuses: [Ollama.StatusEvent] = [.init(status: "success")]
    ) -> Self {
        let failure = Ollama.Failure.refused(.init(message: "no answer was given"), .notFound)
        @Sendable func given<Value>(_ value: Value?) throws(Ollama.Failure) -> Value {
            guard let value else { throw failure }
            return value
        }
        return Self(
            v1: Ollama.API.V1(
                systemone: Ollama.API.V1.Systemone(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                chat: Ollama.API.V1.Chat(
                    completions: Ollama.API.V1.Chat.Completions(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    )
                ),
                completions: Ollama.API.V1.Completions(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                responses: Ollama.API.V1.Responses(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                audio: Ollama.API.V1.Audio(
                    speech: Ollama.API.V1.Audio.Speech(
                        create: { _ throws(Ollama.Failure) in throw failure }
                    ),
                    transcriptions: Ollama.API.V1.Audio.Transcriptions(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    ),
                    translations: Ollama.API.V1.Audio.Translations(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    )
                ),
                models: Ollama.API.V1.Models(
                    list: { _ throws(Ollama.Failure) in throw failure },
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                embeddings: Ollama.API.V1.Embeddings(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                messages: Ollama.API.V1.Messages(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                )
            ),
            api: Ollama.API.Api(
                generate: Ollama.API.Api.Generate(
                    createStream: { _ throws(Ollama.Failure) in HTTP.Stream(generateEvents) },
                    create: { _ throws(Ollama.Failure) in try given(generate) }
                ),
                chat: Ollama.API.Api.Chat(
                    createStream: { _ throws(Ollama.Failure) in HTTP.Stream(chatEvents) },
                    create: { _ throws(Ollama.Failure) in try given(chat) }
                ),
                embedValue: Ollama.API.Api.EmbedValue(
                    create: { _ throws(Ollama.Failure) in try given(embed) }
                ),
                tags: Ollama.API.Api.Tags(
                    get: { _ throws(Ollama.Failure) in try given(models) }
                ),
                ps: Ollama.API.Api.Ps(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                show: Ollama.API.Api.Show(
                    create: { _ throws(Ollama.Failure) in try given(information) }
                ),
                create: Ollama.API.Api.Create(
                    createStream: { _ throws(Ollama.Failure) in HTTP.Stream(statuses) },
                    create: { _ throws(Ollama.Failure) in try given(status) }
                ),
                blobs: Ollama.API.Api.Blobs(
                    update: { _ throws(Ollama.Failure) in throw failure },
                    head: { _ throws(Ollama.Failure) in throw failure }
                ),
                copy: Ollama.API.Api.Copy(
                    create: { _ throws(Ollama.Failure) in try given(status) }
                ),
                pull: Ollama.API.Api.Pull(
                    createStream: { _ throws(Ollama.Failure) in HTTP.Stream(statuses) },
                    create: { _ throws(Ollama.Failure) in try given(status) }
                ),
                push: Ollama.API.Api.Push(
                    createStream: { _ throws(Ollama.Failure) in HTTP.Stream(statuses) },
                    create: { _ throws(Ollama.Failure) in try given(status) }
                ),
                delete: Ollama.API.Api.Delete(
                    delete: { _ throws(Ollama.Failure) in }
                ),
                version: Ollama.API.Api.Version(
                    get: { _ throws(Ollama.Failure) in try given(version) }
                ),
                webSearch: Ollama.API.Api.WebSearch(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                webFetch: Ollama.API.Api.WebFetch(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                usage: Ollama.API.Api.Usage(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                balance: Ollama.API.Api.Balance(
                    get: { _ throws(Ollama.Failure) in throw failure }
                )
            )
        )
    }

    public static func failing(_ failure: Ollama.Failure) -> Self {
        Self(
            v1: Ollama.API.V1(
                systemone: Ollama.API.V1.Systemone(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                chat: Ollama.API.V1.Chat(
                    completions: Ollama.API.V1.Chat.Completions(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    )
                ),
                completions: Ollama.API.V1.Completions(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                responses: Ollama.API.V1.Responses(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                audio: Ollama.API.V1.Audio(
                    speech: Ollama.API.V1.Audio.Speech(
                        create: { _ throws(Ollama.Failure) in throw failure }
                    ),
                    transcriptions: Ollama.API.V1.Audio.Transcriptions(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    ),
                    translations: Ollama.API.V1.Audio.Translations(
                        createStream: { _ throws(Ollama.Failure) in throw failure },
                        create: { _ throws(Ollama.Failure) in throw failure }
                    )
                ),
                models: Ollama.API.V1.Models(
                    list: { _ throws(Ollama.Failure) in throw failure },
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                embeddings: Ollama.API.V1.Embeddings(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                messages: Ollama.API.V1.Messages(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                )
            ),
            api: Ollama.API.Api(
                generate: Ollama.API.Api.Generate(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                chat: Ollama.API.Api.Chat(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                embedValue: Ollama.API.Api.EmbedValue(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                tags: Ollama.API.Api.Tags(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                ps: Ollama.API.Api.Ps(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                show: Ollama.API.Api.Show(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                create: Ollama.API.Api.Create(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                blobs: Ollama.API.Api.Blobs(
                    update: { _ throws(Ollama.Failure) in throw failure },
                    head: { _ throws(Ollama.Failure) in throw failure }
                ),
                copy: Ollama.API.Api.Copy(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                pull: Ollama.API.Api.Pull(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                push: Ollama.API.Api.Push(
                    createStream: { _ throws(Ollama.Failure) in throw failure },
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                delete: Ollama.API.Api.Delete(
                    delete: { _ throws(Ollama.Failure) in throw failure }
                ),
                version: Ollama.API.Api.Version(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                webSearch: Ollama.API.Api.WebSearch(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                webFetch: Ollama.API.Api.WebFetch(
                    create: { _ throws(Ollama.Failure) in throw failure }
                ),
                usage: Ollama.API.Api.Usage(
                    get: { _ throws(Ollama.Failure) in throw failure }
                ),
                balance: Ollama.API.Api.Balance(
                    get: { _ throws(Ollama.Failure) in throw failure }
                )
            )
        )
    }

    public static func served(_ api: Ollama.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
