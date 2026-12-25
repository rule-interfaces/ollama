public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolDefinition: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: Ollama.ToolDefinition.Function

        public init(type: String, function: Ollama.ToolDefinition.Function) {
            self.type = type
            self.function = function
        }
    }
}

extension Ollama.ToolDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: JSON
        public var description: String?

        public init(name: String, parameters: JSON, description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}
