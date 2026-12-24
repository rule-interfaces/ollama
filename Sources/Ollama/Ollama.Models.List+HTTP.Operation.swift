public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110

extension Ollama.Models.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "api/tags"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Ollama.Coder<Ollama.Model.List>>, Ollama.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Ollama.Coder()), or: Ollama.Failure.refusal)
    }
}
