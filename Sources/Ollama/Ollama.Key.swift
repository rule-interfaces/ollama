extension Ollama {
    public struct Key: Sendable, Hashable {
        let text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension Ollama.Key: CustomStringConvertible {
    public var description: String { "Ollama.Key(hidden)" }
}

extension Ollama.Key {
    public var authorization: String { "Bearer \(text)" }
}
