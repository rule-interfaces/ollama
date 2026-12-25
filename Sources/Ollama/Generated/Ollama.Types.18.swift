public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var created: Int64
        public var ownedBy: String

        public init(id: String, object: String, created: Int64, ownedBy: String) {
            self.id = id
            self.object = object
            self.created = created
            self.ownedBy = ownedBy
        }
    }
}
