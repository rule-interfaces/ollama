public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: Ollama.API.V1.Chat.Completions { get }
        }
    }
}

extension Ollama.API.V1.Chat: HTTP.Interface {}
