public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionResponse: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}
