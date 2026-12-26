public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneScoreAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneScoreAnswer.TypeValue
        public var score: Double
        public var legend: [String: String]
        public var probabilities: [String: Double]
        public var confidence: Double

        public init(score: Double, legend: [String: String], probabilities: [String: Double], confidence: Double) {
            self.score = score
            self.legend = legend
            self.probabilities = probabilities
            self.confidence = confidence
            self.type = .score
        }

        private init(type: Ollama.SystemOneScoreAnswer.TypeValue, score: Double, legend: [String: String], probabilities: [String: Double], confidence: Double) {
            self.type = type
            self.score = score
            self.legend = legend
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}

extension Ollama.SystemOneScoreAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneScoreAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
