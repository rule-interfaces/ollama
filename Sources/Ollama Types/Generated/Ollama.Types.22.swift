public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Ollama.OpenAIModel.Object
        public var created: Int64
        public var ownedBy: String

        public init(id: String, created: Int64, ownedBy: String) {
            self.id = id
            self.created = created
            self.ownedBy = ownedBy
            self.object = .model
        }

        private init(id: String, object: Ollama.OpenAIModel.Object, created: Int64, ownedBy: String) {
            self.id = id
            self.object = object
            self.created = created
            self.ownedBy = ownedBy
        }
    }
}

extension Ollama.OpenAIModel.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAIModel {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
