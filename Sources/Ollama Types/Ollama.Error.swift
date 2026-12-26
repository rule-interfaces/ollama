extension Ollama {
    public struct Error: Swift.Error, Sendable, Hashable {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}
