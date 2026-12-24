public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110

extension Ollama.Generate.Stream: HTTP.Streamed {
    public static var route: HTTP.Route<Input> {
        .post
        "api/generate"
        HTTP.Header.Exact(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Body.Coded(HTTP.Body.JSON(Ollama.Body<Ollama.Generate.Request>(.streamed)))
    }

    public static func output<Chunks: AsyncSequence & Sendable>(
        reading response: HTTP.Message.Response<Chunks>
    ) throws(Ollama.Failure) -> Ollama.Chunks<Ollama.Generate.Response> where Chunks.Element == [Byte] {
        try Ollama.Chunks(reading: response)
    }

    public static func response(
        writing output: consuming Ollama.Chunks<Ollama.Generate.Response>
    ) async throws(HTTP.Router.Error) -> HTTP.Router.Response {
        try await output.response()
    }
}
