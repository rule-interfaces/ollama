public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesFunctionCall: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.OpenAIResponsesFunctionCall.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var id: String?
        public var namespace: String?

        public init(callId: String, name: String, arguments: String, id: String? = nil, namespace: String? = nil) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.namespace = namespace
            self.type = .functionCall
        }

        private init(type: Ollama.OpenAIResponsesFunctionCall.TypeValue, callId: String, name: String, arguments: String, id: String?, namespace: String?) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.namespace = namespace
        }
    }
}

extension Ollama.OpenAIResponsesFunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.OpenAIResponsesFunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
