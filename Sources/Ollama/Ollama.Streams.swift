public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            func chat(
                _ request: Ollama.API.Api.Chat.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.ChatResponse>

            func generate(
                _ request: Ollama.API.Api.Generate.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.GenerateResponse>

            func create(
                _ request: Ollama.API.Api.Create.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Status.Event>

            func pull(
                _ request: Ollama.API.Api.Pull.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Status.Event>

            func push(
                _ request: Ollama.API.Api.Push.Request.Create
            ) async throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Status.Event>
        }
    }
}

extension Ollama.Streams: HTTP.Interface {}
