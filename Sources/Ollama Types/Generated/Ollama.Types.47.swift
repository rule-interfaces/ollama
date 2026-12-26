public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneNoulAnswer: Hashable, Sendable, JSON.Coded {
        public let type: Ollama.SystemOneNoulAnswer.TypeValue
        public var noul: Double

        public init(noul: Double) {
            self.noul = noul
            self.type = .noul
        }

        private init(type: Ollama.SystemOneNoulAnswer.TypeValue, noul: Double) {
            self.type = type
            self.noul = noul
        }
    }
}

extension Ollama.SystemOneNoulAnswer.TypeValue {
    public var description: String { rawValue }
}

extension Ollama.SystemOneNoulAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noul
    }
}
