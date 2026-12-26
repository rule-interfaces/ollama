public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchResult: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var content: String

        public init(title: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, content: String) {
            self.title = title
            self.url = url
            self.content = content
        }
    }
}
