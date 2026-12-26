public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelList: Hashable, Sendable, JSON.Coded {
        public let object: Ollama.OpenAIModelList.Object
        public var data: [Ollama.OpenAIModel]

        public init(data: [Ollama.OpenAIModel]) {
            self.data = data
            self.object = .list
        }

        private init(object: Ollama.OpenAIModelList.Object, data: [Ollama.OpenAIModel]) {
            self.object = object
            self.data = data
        }
    }
}

extension Ollama.OpenAIModelList.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAIModelList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
