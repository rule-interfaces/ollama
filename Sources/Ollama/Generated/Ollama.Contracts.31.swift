public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OllamaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var generate: OllamaContracts.API.Api.Generate { get }
            var chat: OllamaContracts.API.Api.Chat { get }
            var embedValue: OllamaContracts.API.Api.EmbedValue { get }
            var tags: OllamaContracts.API.Api.Tags { get }
            var ps: OllamaContracts.API.Api.Ps { get }
            var show: OllamaContracts.API.Api.Show { get }
            var create: OllamaContracts.API.Api.Create { get }
            var blobs: OllamaContracts.API.Api.Blobs { get }
            var copy: OllamaContracts.API.Api.Copy { get }
            var pull: OllamaContracts.API.Api.Pull { get }
            var push: OllamaContracts.API.Api.Push { get }
            var delete: OllamaContracts.API.Api.Delete { get }
            var version: OllamaContracts.API.Api.Version { get }
            var webSearch: OllamaContracts.API.Api.WebSearch { get }
            var webFetch: OllamaContracts.API.Api.WebFetch { get }
            var usage: OllamaContracts.API.Api.Usage { get }
            var balance: OllamaContracts.API.Api.Balance { get }
        }
    }
}

extension OllamaContracts.API.Api: HTTP.Interface {}
