public import Cardinal

extension Ollama.Usage {
    public struct Phase: Sendable, Hashable {
        public var tokens: Cardinal?

        public var duration: Duration?

        public init(tokens: Cardinal? = nil, duration: Duration? = nil) {
            self.tokens = tokens
            self.duration = duration
        }
    }
}
