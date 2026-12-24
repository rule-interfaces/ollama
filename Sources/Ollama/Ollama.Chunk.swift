extension Ollama {
    public protocol Chunk: Ollama.Document, Hashable {
        var ends: Bool { get }
    }
}
