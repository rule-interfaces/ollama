public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.ToolDefinition.TypeValue
        public var function: Ollama.ToolDefinition.Function

        public init(function: Ollama.ToolDefinition.Function) {
            self.function = function
            self.type = .function
        }

        private init(type: Ollama.ToolDefinition.TypeValue, function: Ollama.ToolDefinition.Function) {
            self.type = type
            self.function = function
        }
    }
}

extension Ollama.ToolDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.ToolDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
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
