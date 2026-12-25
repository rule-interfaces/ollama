public import Byte
public import JSON

extension Ollama.Path {
    public struct Api: Sendable {
        let contract: Ollama.API
        public var generate: Ollama.Path.Api.Generate { .init(contract: contract) }
        public var chat: Ollama.Path.Api.Chat { .init(contract: contract) }
        public var embed: Ollama.Path.Api.Embed { .init(contract: contract) }
        public var tags: Ollama.Path.Api.Tags { .init(contract: contract) }
        public var ps: Ollama.Path.Api.Ps { .init(contract: contract) }
        public var show: Ollama.Path.Api.Show { .init(contract: contract) }
        public var create: Ollama.Path.Api.Create { .init(contract: contract) }
        public var blobs: Ollama.Path.Api.Blobs { .init(contract: contract) }
        public var copy: Ollama.Path.Api.Copy { .init(contract: contract) }
        public var pull: Ollama.Path.Api.Pull { .init(contract: contract) }
        public var push: Ollama.Path.Api.Push { .init(contract: contract) }
        public var delete: Ollama.Path.Api.Delete { .init(contract: contract) }
        public var version: Ollama.Path.Api.Version { .init(contract: contract) }
        public var webSearch: Ollama.Path.Api.WebSearch { .init(contract: contract) }
        public var webFetch: Ollama.Path.Api.WebFetch { .init(contract: contract) }
        public var usage: Ollama.Path.Api.Usage { .init(contract: contract) }
        public var balance: Ollama.Path.Api.Balance { .init(contract: contract) }
        public func digest(_ digest: String) -> Ollama.Path.Api.Digest { .init(contract: contract, digest: digest) }

        public struct Generate: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                stream: Bool,
                prompt: String? = nil,
                suffix: String? = nil,
                images: [String]? = nil,
                format: Ollama.API.Api.Generate.Request.Create.Format? = nil,
                system: String? = nil,
                think: Ollama.ThinkValue? = nil,
                raw: Bool? = nil,
                keepAlive: Ollama.API.Api.Generate.Request.Create.KeepAlive? = nil,
                options: Ollama.ModelOptions? = nil,
                logprobs: Bool? = nil,
                topLogprobs: Int64? = nil
            ) async throws(Ollama.Failure) -> Ollama.GenerateResponse {
                try await self.contract.api.generate.create(
                    Ollama.API.Api.Generate.Request.Create(
                        model: model,
                        stream: stream,
                        prompt: prompt,
                        suffix: suffix,
                        images: images,
                        format: format,
                        system: system,
                        think: think,
                        raw: raw,
                        keepAlive: keepAlive,
                        options: options,
                        logprobs: logprobs,
                        topLogprobs: topLogprobs
                    )
                )
            }
        }

        public struct Chat: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                messages: [Ollama.ChatMessage],
                stream: Bool,
                tools: [Ollama.ToolDefinition]? = nil,
                format: Ollama.API.Api.Chat.Request.Create.Format? = nil,
                options: Ollama.ModelOptions? = nil,
                think: Ollama.ThinkValue? = nil,
                keepAlive: Ollama.API.Api.Chat.Request.Create.KeepAlive? = nil,
                logprobs: Bool? = nil,
                topLogprobs: Int64? = nil
            ) async throws(Ollama.Failure) -> Ollama.ChatResponse {
                try await self.contract.api.chat.create(
                    Ollama.API.Api.Chat.Request.Create(
                        model: model,
                        messages: messages,
                        stream: stream,
                        tools: tools,
                        format: format,
                        options: options,
                        think: think,
                        keepAlive: keepAlive,
                        logprobs: logprobs,
                        topLogprobs: topLogprobs
                    )
                )
            }
        }

        public struct Embed: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                input: Ollama.API.Api.EmbedValue.Request.Create.Input,
                truncate: Bool? = nil,
                dimensions: Int64? = nil,
                keepAlive: String? = nil,
                options: Ollama.ModelOptions? = nil
            ) async throws(Ollama.Failure) -> Ollama.EmbedResponse {
                try await self.contract.api.embedValue.create(
                    Ollama.API.Api.EmbedValue.Request.Create(model: model, input: input, truncate: truncate, dimensions: dimensions, keepAlive: keepAlive, options: options)
                )
            }
        }

        public struct Tags: Sendable {
            let contract: Ollama.API
            public func get() async throws(Ollama.Failure) -> Ollama.ListResponse { try await self.contract.api.tags.get() }
        }

        public struct Ps: Sendable {
            let contract: Ollama.API
            public func get() async throws(Ollama.Failure) -> Ollama.PsResponse { try await self.contract.api.ps.get() }
        }

        public struct Show: Sendable {
            let contract: Ollama.API
            public func create(model: String, verbose: Bool? = nil) async throws(Ollama.Failure) -> Ollama.ShowResponse {
                try await self.contract.api.show.create(Ollama.API.Api.Show.Request.Create(model: model, verbose: verbose))
            }
        }

        public struct Create: Sendable {
            let contract: Ollama.API
            public func create(
                model: String,
                stream: Bool,
                from: String? = nil,
                template: String? = nil,
                renderer: String? = nil,
                parser: String? = nil,
                files: [String: String]? = nil,
                draftFiles: [String: String]? = nil,
                license: Ollama.API.Api.Create.Request.Create.License? = nil,
                system: String? = nil,
                parameters: JSON? = nil,
                messages: [Ollama.ChatMessage]? = nil,
                quantize: String? = nil,
                draftQuantize: String? = nil,
                requires: String? = nil,
                capabilities: [String]? = nil
            ) async throws(Ollama.Failure) -> Ollama.StatusResponse {
                try await self.contract.api.create.create(
                    Ollama.API.Api.Create.Request.Create(
                        model: model,
                        stream: stream,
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

        public struct Blobs: Sendable {
            let contract: Ollama.API
        }

        public struct Copy: Sendable {
            let contract: Ollama.API
            public func create(source: String, destination: String) async throws(Ollama.Failure) -> Ollama.StatusResponse {
                try await self.contract.api.copy.create(Ollama.API.Api.Copy.Request.Create(source: source, destination: destination))
            }
        }

        public struct Pull: Sendable {
            let contract: Ollama.API
            public func create(model: String, stream: Bool, insecure: Bool? = nil) async throws(Ollama.Failure) -> Ollama.StatusResponse {
                try await self.contract.api.pull.create(Ollama.API.Api.Pull.Request.Create(model: model, stream: stream, insecure: insecure))
            }
        }

        public struct Push: Sendable {
            let contract: Ollama.API
            public func create(model: String, stream: Bool, insecure: Bool? = nil) async throws(Ollama.Failure) -> Ollama.StatusResponse {
                try await self.contract.api.push.create(Ollama.API.Api.Push.Request.Create(model: model, stream: stream, insecure: insecure))
            }
        }

        public struct Delete: Sendable {
            let contract: Ollama.API
            public func delete(model: String) async throws(Ollama.Failure) { try await self.contract.api.delete.delete(Ollama.API.Api.Delete.Request.Delete(model: model)) }
        }

        public struct Version: Sendable {
            let contract: Ollama.API
            public func get() async throws(Ollama.Failure) -> Ollama.VersionResponse { try await self.contract.api.version.get() }
        }

        public struct WebSearch: Sendable {
            let contract: Ollama.API
            public func create(query: String, maxResults: Int64? = nil) async throws(Ollama.Failure) -> Ollama.WebSearchResponse {
                try await self.contract.api.webSearch.create(Ollama.API.Api.WebSearch.Request.Create(query: query, maxResults: maxResults))
            }
        }

        public struct WebFetch: Sendable {
            let contract: Ollama.API
            public func create(url: String) async throws(Ollama.Failure) -> Ollama.WebFetchResponse { try await self.contract.api.webFetch.create(Ollama.API.Api.WebFetch.Request.Create(url: url)) }
        }

        public struct Usage: Sendable {
            let contract: Ollama.API
            public func get(
                range: Ollama.API.Api.Usage.Request.GetQuery.Range? = nil,
                scope: Ollama.API.Api.Usage.Request.GetQuery.Scope? = nil,
                groupBy: String? = nil
            ) async throws(Ollama.Failure) -> Ollama.UsageResponse { try await self.contract.api.usage.get(Ollama.API.Api.Usage.Request.GetQuery(range: range, scope: scope, groupBy: groupBy)) }
        }

        public struct Balance: Sendable {
            let contract: Ollama.API
            public func get() async throws(Ollama.Failure) -> Ollama.BalanceResponse { try await self.contract.api.balance.get() }
        }

        public struct Digest: Sendable {
            let contract: Ollama.API
            let digest: String
            public func update(_ request: [Byte]) async throws(Ollama.Failure) { try await self.contract.api.blobs.update(digest: self.digest, request) }
            public func head() async throws(Ollama.Failure) { try await self.contract.api.blobs.head(digest: self.digest) }
        }
    }
}
