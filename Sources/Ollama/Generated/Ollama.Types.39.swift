public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemOneNoulAnswer: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var noul: Double

        public init(type: String, noul: Double) {
            self.type = type
            self.noul = noul
        }
    }
}
