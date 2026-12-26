public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMessage: Hashable, Sendable, JSON.Coded {
        public var role: Ollama.ChatMessage.Role
        public var content: String
        public var images: [String]?
        public var toolCalls: [Ollama.ToolCall]?
        public var thinking: String?
        public var toolName: String?

        public init(role: Ollama.ChatMessage.Role, content: String, images: [String]? = nil, toolCalls: [Ollama.ToolCall]? = nil, thinking: String? = nil, toolName: String? = nil) {
            self.role = role
            self.content = content
            self.images = images
            self.toolCalls = toolCalls
            self.thinking = thinking
            self.toolName = toolName
        }
    }
}

extension Ollama.ChatMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "user": .user
            case "assistant": .assistant
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .user: "user"
        case .assistant: "assistant"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Ollama.ChatMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case user
        case assistant
        case tool
        case other(String)
    }
}
