public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110

extension Ollama.Generate.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "api/generate"
        HTTP.Body.Coded(HTTP.Body.JSON(Ollama.Body<Ollama.Generate.Request>(.whole)))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Ollama.Coder<Ollama.Generate.Response>>, Ollama.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Ollama.Coder()), or: Ollama.Failure.refusal)
    }
}
