public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIChatToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var index: Int64?
        public var type: String?
        public var function: Ollama.OpenAIChatToolCall.Function?

        public init(id: String? = nil, index: Int64? = nil, type: String? = nil, function: Ollama.OpenAIChatToolCall.Function? = nil) {
            self.id = id
            self.index = index
            self.type = type
            self.function = function
        }
    }
}

extension Ollama.OpenAIChatToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arguments: String?

        public init(name: String? = nil, arguments: String? = nil) {
            self.name = name
            self.arguments = arguments
        }
    }
}
