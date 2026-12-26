public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneChoiceQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneChoiceQuestion.TypeValue
        public var instructions: Ollama.SystemOneContent
        public var criteria: [String: String]

        public init(instructions: Ollama.SystemOneContent, criteria: [String: String]) {
            self.instructions = instructions
            self.criteria = criteria
            self.type = .choice
        }

        private init(type: Ollama.SystemOneChoiceQuestion.TypeValue, instructions: Ollama.SystemOneContent, criteria: [String: String]) {
            self.type = type
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}

extension Ollama.SystemOneChoiceQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneChoiceQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case choice
    }
}
