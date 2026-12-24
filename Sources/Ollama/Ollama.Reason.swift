extension Ollama {
    public struct Reason: Sendable, Hashable {
        public var text: String

        public init(_ text: String) {
            self.text = text
        }
    }
}

extension Ollama.Reason {
    public static let stop = Self("stop")

    public static let length = Self("length")

    public static let load = Self("load")

    public static let unload = Self("unload")
}
