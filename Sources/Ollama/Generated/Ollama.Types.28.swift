public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedResponse: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var embeddings: [[Double]]?
        public var totalDuration: Int64?
        public var loadDuration: Int64?
        public var promptEvalCount: Int64?

        public init(model: String? = nil, embeddings: [[Double]]? = nil, totalDuration: Int64? = nil, loadDuration: Int64? = nil, promptEvalCount: Int64? = nil) {
            self.model = model
            self.embeddings = embeddings
            self.totalDuration = totalDuration
            self.loadDuration = loadDuration
            self.promptEvalCount = promptEvalCount
        }
    }
}
