public import HTTP
public import HTTP_Router_Stream
public import JSON
public import Ollama_Types

extension Ollama.Path.Api {
    public struct Create: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.Api {
    public var create: Ollama.Path.Api.Create { .init(contract: contract) }
}

extension Ollama.Path.Api.Create {
    public func create(
        model: String,
        from: String? = nil,
        template: String? = nil,
        renderer: String? = nil,
        parser: String? = nil,
        files: [String: String]? = nil,
        draftFiles: [String: String]? = nil,
        license: OllamaContracts.API.Api.Create.Request.Create.License? = nil,
        system: String? = nil,
        parameters: JSON? = nil,
        messages: [Ollama.ChatMessage]? = nil,
        quantize: String? = nil,
        draftQuantize: String? = nil,
        requires: String? = nil,
        capabilities: [String]? = nil
    ) async throws(Ollama.Failure) -> Ollama.StatusResponse {
        try await self.contract.api.create.create(
            OllamaContracts.API.Api.Create.Request.Create(
                model: model,
                from: from,
                template: template,
                renderer: renderer,
                parser: parser,
                files: files,
                draftFiles: draftFiles,
                license: license,
                system: system,
                parameters: parameters,
                messages: messages,
                quantize: quantize,
                draftQuantize: draftQuantize,
                requires: requires,
                capabilities: capabilities
            )
        )
    }

    public func createStream(
        model: String,
        from: String? = nil,
        template: String? = nil,
        renderer: String? = nil,
        parser: String? = nil,
        files: [String: String]? = nil,
        draftFiles: [String: String]? = nil,
        license: OllamaContracts.API.Api.Create.Request.Create.License? = nil,
        system: String? = nil,
        parameters: JSON? = nil,
        messages: [Ollama.ChatMessage]? = nil,
        quantize: String? = nil,
        draftQuantize: String? = nil,
        requires: String? = nil,
        capabilities: [String]? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.StatusEvent, Ollama.Failure> {
        try await self.contract.api.create.createStream(
            OllamaContracts.API.Api.Create.Request.Create(
                model: model,
                from: from,
                template: template,
                renderer: renderer,
                parser: parser,
                files: files,
                draftFiles: draftFiles,
                license: license,
                system: system,
                parameters: parameters,
                messages: messages,
                quantize: quantize,
                draftQuantize: draftQuantize,
                requires: requires,
                capabilities: capabilities
            )
        )
    }
}
