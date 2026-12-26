public import Ollama

extension Ollama.Streams {
    public static func answering(
        chat: [Ollama.ChatResponse] = [],
        generate: [Ollama.GenerateResponse] = [],
        status: [Ollama.Status.Event] = [.init(status: "success")]
    ) -> Self {
        Self(
            chat: { _ throws(Ollama.Failure) in Ollama.Chunks(chat) },
            generate: { _ throws(Ollama.Failure) in Ollama.Chunks(generate) },
            create: { _ throws(Ollama.Failure) in Ollama.Chunks(status) },
            pull: { _ throws(Ollama.Failure) in Ollama.Chunks(status) },
            push: { _ throws(Ollama.Failure) in Ollama.Chunks(status) }
        )
    }

    public static func failing(_ failure: Ollama.Failure) -> Self {
        Self(
            chat: { _ throws(Ollama.Failure) in throw failure },
            generate: { _ throws(Ollama.Failure) in throw failure },
            create: { _ throws(Ollama.Failure) in throw failure },
            pull: { _ throws(Ollama.Failure) in throw failure },
            push: { _ throws(Ollama.Failure) in throw failure }
        )
    }
}
