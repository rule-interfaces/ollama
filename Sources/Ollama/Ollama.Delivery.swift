extension Ollama {
    public enum Delivery: Sendable, Hashable {
        case whole

        case streamed
    }
}
