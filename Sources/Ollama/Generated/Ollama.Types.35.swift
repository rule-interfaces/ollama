public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebFetchResponse: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var content: String
        public var links: [String]?

        public init(title: String, content: String, links: [String]? = nil) {
            self.title = title
            self.content = content
            self.links = links
        }
    }
}
