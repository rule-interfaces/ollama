public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneChoiceQuestion: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var instructions: Ollama.SystemOneContent
        public var criteria: [String: String]

        public init(type: String, instructions: Ollama.SystemOneContent, criteria: [String: String]) {
            self.type = type
            self.instructions = instructions
            self.criteria = criteria
        }
    }
}
