public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [Ollama.OpenAIModel]

        public init(object: String, data: [Ollama.OpenAIModel]) {
            self.object = object
            self.data = data
        }
    }
}
