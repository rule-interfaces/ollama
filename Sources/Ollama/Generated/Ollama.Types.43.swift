public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCall: Hashable, Sendable, JSON.Coded {
        public var function: Ollama.ToolCall.Function?
        public var id: String?

        public init(function: Ollama.ToolCall.Function? = nil, id: String? = nil) {
            self.function = function
            self.id = id
        }
    }
}

extension Ollama.ToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var arguments: JSON?

        public init(name: String, description: String? = nil, arguments: JSON? = nil) {
            self.name = name
            self.description = description
            self.arguments = arguments
        }
    }
}
