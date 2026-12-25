public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Ollama.API.Api {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blobs: Blobs.Interface, Sendable {
        public protocol Interface {
            func update(digest: String, _ request: [Byte]) async throws(Ollama.Failure)
            func head(digest: String) async throws(Ollama.Failure)
        }
    }
}

extension Ollama.API.Api.Blobs: HTTP.Interface {}

extension Ollama.API.Api.Blobs.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/blobs"
        \.digest
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension Ollama.API.Api.Blobs.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/blobs"
        \.digest
    }
}
