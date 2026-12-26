public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Digest: Sendable {
        package let contract: OllamaContracts.API
        package let digest: String
    }
}

extension Ollama.Path.Api {
    public func digest(_ digest: String) -> Ollama.Path.Api.Digest { .init(contract: contract, digest: digest) }
}

extension Ollama.Path.Api.Digest {
    public func update(_ request: [Byte]) async throws(Ollama.Failure) { _ = try await self.contract.api.blobs.update(digest: self.digest, request) }

    public func head() async throws(Ollama.Failure) { try await self.contract.api.blobs.head(digest: self.digest) }

    public func updateReply(_ request: [Byte]) async throws(Ollama.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.api.blobs.update(digest: self.digest, request)
    }
}
