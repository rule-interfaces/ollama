public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIGenerationFunction: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parameters: JSON?

        public init(name: String, description: String? = nil, parameters: JSON? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}
