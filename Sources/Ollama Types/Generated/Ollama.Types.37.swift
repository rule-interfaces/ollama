public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PsResponse: Hashable, Sendable, JSON.Coded {
        public var models: [Ollama.Ps]?

        public init(models: [Ollama.Ps]? = nil) {
            self.models = models
        }
    }
}
