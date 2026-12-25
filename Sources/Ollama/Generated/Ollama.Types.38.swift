public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var choice: String
        public var probabilities: [String: Double]
        public var confidence: Double

        public init(type: String, choice: String, probabilities: [String: Double], confidence: Double) {
            self.type = type
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}
