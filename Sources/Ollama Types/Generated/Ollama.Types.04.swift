public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneScoreQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneScoreQuestion.TypeValue
        public var instructions: Ollama.SystemOneContent
        public var criteria: [String]

        public init(instructions: Ollama.SystemOneContent, criteria: [String]) {
            self.instructions = instructions
            self.criteria = criteria
            self.type = .score
        }

        private init(type: Ollama.SystemOneScoreQuestion.TypeValue, instructions: Ollama.SystemOneContent, criteria: [String]) {
            self.type = type
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}

extension Ollama.SystemOneScoreQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneScoreQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
