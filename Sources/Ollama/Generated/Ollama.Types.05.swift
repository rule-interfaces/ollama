public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneResponse: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var answers: [String: Ollama.SystemOneResponse.Answers]
        public var usage: Ollama.SystemOneResponse.Usage

        public init(model: String, answers: [String: Ollama.SystemOneResponse.Answers], usage: Ollama.SystemOneResponse.Usage) {
            self.model = model
            self.answers = answers
            self.usage = usage
        }
    }
}

extension Ollama.SystemOneResponse {
    public enum Answers: Hashable, Sendable, JSON.Coded {
        indirect case systemOneChoiceAnswer(Ollama.SystemOneChoiceAnswer)
        indirect case systemOneNoulAnswer(Ollama.SystemOneNoulAnswer)
        indirect case systemOneScoreAnswer(Ollama.SystemOneScoreAnswer)
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("score") { return .systemOneScoreAnswer(try Ollama.SystemOneScoreAnswer.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("choice") { return .systemOneChoiceAnswer(try Ollama.SystemOneChoiceAnswer.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("noul") { return .systemOneNoulAnswer(try Ollama.SystemOneNoulAnswer.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .systemOneChoiceAnswer(let value): try Ollama.SystemOneChoiceAnswer.coder.json(value)
                    case .systemOneNoulAnswer(let value): try Ollama.SystemOneNoulAnswer.coder.json(value)
                    case .systemOneScoreAnswer(let value): try Ollama.SystemOneScoreAnswer.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Ollama.SystemOneResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64

        public init(inputTokens: Int64, outputTokens: Int64) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}
