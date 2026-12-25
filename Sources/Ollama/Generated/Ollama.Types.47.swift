public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchResult: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var url: String
        public var content: String

        public init(title: String, url: String, content: String) {
            self.title = title
            self.url = url
            self.content = content
        }
    }
}
