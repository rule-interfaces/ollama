public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Ollama_Types

extension OllamaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blobs: Blobs.Interface, Sendable {
        public protocol Interface {
            func update(digest: String, _ request: [Byte]) async throws(Ollama.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func head(digest: String) async throws(Ollama.Failure)
        }
    }
}

extension OllamaContracts.API.Api.Blobs: HTTP.Interface {}

extension OllamaContracts.API.Api.Blobs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/blobs"
        \.digest
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Ollama.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Ollama.Failure.refusal)
    }
}

extension OllamaContracts.API.Api.Blobs.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/blobs"
        \.digest
    }
}
