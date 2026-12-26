public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneNoulQuestion: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneNoulQuestion.TypeValue
        public var instructions: Ollama.SystemOneContent
        public var criteria: Ollama.SystemOneNoulQuestion.Criteria?

        public init(instructions: Ollama.SystemOneContent, criteria: Ollama.SystemOneNoulQuestion.Criteria? = nil) {
            self.instructions = instructions
            self.criteria = criteria
            self.type = .noul
        }

        private init(type: Ollama.SystemOneNoulQuestion.TypeValue, instructions: Ollama.SystemOneContent, criteria: Ollama.SystemOneNoulQuestion.Criteria?) {
            self.type = type
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}

extension Ollama.SystemOneNoulQuestion.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneNoulQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noul
    }
}

extension Ollama.SystemOneNoulQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var `false`: String?
        public var `true`: String?

        public init(false: String? = nil, true: String? = nil) {
            self.`false` = `false`
            self.`true` = `true`
        }
    }
}
