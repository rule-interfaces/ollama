public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneChoiceAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneChoiceAnswer.TypeValue
        public var choice: String
        public var probabilities: [String: Double]
        public var confidence: Double

        public init(choice: String, probabilities: [String: Double], confidence: Double) {
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
            self.type = .choice
        }

        private init(type: Ollama.SystemOneChoiceAnswer.TypeValue, choice: String, probabilities: [String: Double], confidence: Double) {
            self.type = type
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}

extension Ollama.SystemOneChoiceAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneChoiceAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
