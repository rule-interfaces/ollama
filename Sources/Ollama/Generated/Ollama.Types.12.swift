public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesFunctionCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var arguments: String
        public var id: String?
        public var namespace: String?

        public init(type: String, callId: String, name: String, arguments: String, id: String? = nil, namespace: String? = nil) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.id = id
            self.namespace = namespace
        }
    }
}
