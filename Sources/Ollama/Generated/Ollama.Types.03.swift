public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneNoulQuestion: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: Ollama.SystemOneContent
        public var criteria: Ollama.SystemOneNoulQuestion.Criteria?

        public init(type: String, instructions: Ollama.SystemOneContent, criteria: Ollama.SystemOneNoulQuestion.Criteria? = nil) {
            self.type = type
            self.instructions = instructions
            self.criteria = criteria
        }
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
