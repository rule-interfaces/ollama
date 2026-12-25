extension Ollama {
    public struct Path: Sendable {
        let contract: Ollama.API
        public var v1: Ollama.Path.V1 { .init(contract: contract) }
        public var api: Ollama.Path.Api { .init(contract: contract) }

        public init(_ api: Ollama.API) { contract = api }
    }
}
