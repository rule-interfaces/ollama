public import Ollama

extension Ollama.API {
    public static func answering(
        chat: [Ollama.Chat.Response] = [],
        generate: [Ollama.Generate.Response] = [],
        embed: Ollama.Embed.Response = .init(model: "", embeddings: []),
        models: Ollama.Model.List = .init(models: []),
        information: Ollama.Model.Information = .init(),
        pull: [Ollama.Model.Pull.Status] = [.init(status: "success")]
    ) -> Self {
        let absent = Ollama.Failure.refused(.init(message: "no answer was given"), .notFound)
        return Self(
            chat: Ollama.Chat(
                stream: { _ throws(Ollama.Failure) in Ollama.Chunks(chat) },
                create: { _ throws(Ollama.Failure) in
                    guard let last = chat.last else { throw absent }
                    return last
                }
            ),
            generate: Ollama.Generate(
                stream: { _ throws(Ollama.Failure) in Ollama.Chunks(generate) },
                create: { _ throws(Ollama.Failure) in
                    guard let last = generate.last else { throw absent }
                    return last
                }
            ),
            embed: Ollama.Embed(create: { _ throws(Ollama.Failure) in embed }),
            models: Ollama.Models(
                list: { _ throws(Ollama.Failure) in models },
                show: { _ throws(Ollama.Failure) in information },
                pull: { _ throws(Ollama.Failure) in Ollama.Chunks(pull) },
                remove: { _ throws(Ollama.Failure) in }
            )
        )
    }

    public static func failing(_ failure: Ollama.Failure) -> Self {
        Self(
            chat: Ollama.Chat(
                stream: { _ throws(Ollama.Failure) in throw failure },
                create: { _ throws(Ollama.Failure) in throw failure }
            ),
            generate: Ollama.Generate(
                stream: { _ throws(Ollama.Failure) in throw failure },
                create: { _ throws(Ollama.Failure) in throw failure }
            ),
            embed: Ollama.Embed(create: { _ throws(Ollama.Failure) in throw failure }),
            models: Ollama.Models(
                list: { _ throws(Ollama.Failure) in throw failure },
                show: { _ throws(Ollama.Failure) in throw failure },
                pull: { _ throws(Ollama.Failure) in throw failure },
                remove: { _ throws(Ollama.Failure) in throw failure }
            )
        )
    }

    public static func served(_ api: Ollama.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
