public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesFunctionCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.OpenAIResponsesFunctionCallOutput.TypeValue
        public var output: Ollama.OpenAIResponsesFunctionCallOutput.Output
        public var id: String?
        public var callId: String?
        public var name: String?
        public var namespace: String?

        public init(output: Ollama.OpenAIResponsesFunctionCallOutput.Output, id: String? = nil, callId: String? = nil, name: String? = nil, namespace: String? = nil) {
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
            self.type = .functionCallOutput
        }

        private init(
            type: Ollama.OpenAIResponsesFunctionCallOutput.TypeValue,
            output: Ollama.OpenAIResponsesFunctionCallOutput.Output,
            id: String?,
            callId: String?,
            name: String?,
            namespace: String?
        ) {
            self.type = type
            self.output = output
            self.id = id
            self.callId = callId
            self.name = name
            self.namespace = namespace
        }
    }
}

extension Ollama.OpenAIResponsesFunctionCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.OpenAIResponsesFunctionCallOutput.Output {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Ollama.OpenAIResponsesFunctionCallOutput.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Ollama.OpenAIResponsesFunctionCallOutput.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ollama.OpenAIResponsesFunctionCallOutput.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String?

        public init(type: String, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}

extension Ollama.OpenAIResponsesFunctionCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension Ollama.OpenAIResponsesFunctionCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Ollama.OpenAIResponsesFunctionCallOutput.Output.List])
        case other(JSON)
    }
}
