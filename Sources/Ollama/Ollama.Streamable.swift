public import JSON

extension Ollama {
    public protocol Streamable: JSON.Coded, Hashable, Sendable {
        var stream: Bool { get set }
    }
}

extension Ollama.API.Api.Chat.Request.Create: Ollama.Streamable {}
extension Ollama.API.Api.Generate.Request.Create: Ollama.Streamable {}
extension Ollama.API.Api.Create.Request.Create: Ollama.Streamable {}
extension Ollama.API.Api.Pull.Request.Create: Ollama.Streamable {}
extension Ollama.API.Api.Push.Request.Create: Ollama.Streamable {}
