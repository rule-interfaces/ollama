public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponse: Hashable, Sendable, JSON.Coded {
        public var models: [Ollama.ModelSummary]?

        public init(models: [Ollama.ModelSummary]? = nil) {
            self.models = models
        }
    }
}
