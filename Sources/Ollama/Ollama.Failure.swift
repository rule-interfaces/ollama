public import IETF_RFC_9110

extension Ollama {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Ollama.Error?, IETF.RFC.`9110`.Status)

        case failed(Ollama.Error)

        case truncated

        case unreachable

        case unreadable
    }
}
