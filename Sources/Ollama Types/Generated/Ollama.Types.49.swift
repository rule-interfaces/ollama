public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIGenerationUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var promptTokensDetails: Ollama.OpenAIGenerationUsage.PromptTokensDetails?

        public init(promptTokens: Int64, completionTokens: Int64, totalTokens: Int64, promptTokensDetails: Ollama.OpenAIGenerationUsage.PromptTokensDetails? = nil) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.promptTokensDetails = promptTokensDetails
        }
    }
}

extension Ollama.OpenAIGenerationUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64?

        public init(cachedTokens: Int64? = nil) {
            self.cachedTokens = cachedTokens
        }
    }
}
