public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110

extension Ollama.Streams.Chat: HTTP.Streamed {
    public static var route: HTTP.Route<Input> {
        .post
        "api/chat"
        HTTP.Header.Exact(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.Coded(HTTP.Body.JSON(Ollama.Body<Ollama.API.Api.Chat.Request.Create>()))
    }

    public static func output<Chunks: AsyncSequence & Sendable>(
        reading response: HTTP.Message.Response<Chunks>
    ) throws(Ollama.Failure) -> Ollama.Chunks<Ollama.ChatResponse> where Chunks.Element == [Byte] {
        try Ollama.Chunks(reading: response)
    }

    public static func response(
        writing output: consuming Ollama.Chunks<Ollama.ChatResponse>
    ) async throws(HTTP.Router.Error) -> HTTP.Router.Response {
        try await output.response()
    }
}
