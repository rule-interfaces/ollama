public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneScoreAnswer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var score: Double
        public var legend: [String: String]
        public var probabilities: [String: Double]
        public var confidence: Double

        public init(type: String, score: Double, legend: [String: String], probabilities: [String: Double], confidence: Double) {
            self.type = type
            self.score = score
            self.legend = legend
            self.probabilities = probabilities
            self.confidence = confidence
        }
    }
}
