extension Ollama.Chat.Message {
    public enum Role: String, Sendable, Hashable {
        case system

        case user

        case assistant

        case tool
    }
}
