public import JSON

extension Ollama {
    public protocol Chunk: JSON.Coded, Hashable, Sendable {
        var isAnswer: Bool { get }

        var ends: Bool { get }
    }
}

extension Ollama.ChatResponse: Ollama.Chunk {
    public var isAnswer: Bool { done != nil }

    public var ends: Bool { done == true }
}

extension Ollama.GenerateResponse: Ollama.Chunk {
    public var isAnswer: Bool { done != nil }

    public var ends: Bool { done == true }
}

extension Ollama.Status.Event: Ollama.Chunk {
    public var isAnswer: Bool { status != nil }

    public var ends: Bool { status == "success" }
}
