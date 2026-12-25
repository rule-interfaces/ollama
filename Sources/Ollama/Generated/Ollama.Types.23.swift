public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelOptions: Hashable, Sendable, JSON.Coded {
        public var seed: Int64?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?
        public var minP: Double?
        public var stop: Ollama.ModelOptions.Stop?
        public var numCtx: Int64?
        public var numPredict: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            seed: Int64? = nil,
            temperature: Double? = nil,
            topK: Int64? = nil,
            topP: Double? = nil,
            minP: Double? = nil,
            stop: Ollama.ModelOptions.Stop? = nil,
            numCtx: Int64? = nil,
            numPredict: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.seed = seed
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
            self.minP = minP
            self.stop = stop
            self.numCtx = numCtx
            self.numPredict = numPredict
            self.additional = additional
        }
    }
}

extension Ollama.ModelOptions {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: Ollama.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
