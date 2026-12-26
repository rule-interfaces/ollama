public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAITranscriptionStreamEvent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var delta: String?
        public var text: String?

        public init(type: String, delta: String? = nil, text: String? = nil) {
            self.type = type
            self.delta = delta
            self.text = text
        }
    }
}
