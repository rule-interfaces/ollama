public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110

extension Ollama.Models.Remove: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .delete
        "api/delete"
        HTTP.Body.Coded(HTTP.Body.JSON(Ollama.Coder<Ollama.Model.Removal>()))
    }
}
