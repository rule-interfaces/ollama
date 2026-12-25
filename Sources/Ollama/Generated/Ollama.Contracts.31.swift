public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var generate: Ollama.API.Api.Generate { get }
            var chat: Ollama.API.Api.Chat { get }
            var embedValue: Ollama.API.Api.EmbedValue { get }
            var tags: Ollama.API.Api.Tags { get }
            var ps: Ollama.API.Api.Ps { get }
            var show: Ollama.API.Api.Show { get }
            var create: Ollama.API.Api.Create { get }
            var blobs: Ollama.API.Api.Blobs { get }
            var copy: Ollama.API.Api.Copy { get }
            var pull: Ollama.API.Api.Pull { get }
            var push: Ollama.API.Api.Push { get }
            var delete: Ollama.API.Api.Delete { get }
            var version: Ollama.API.Api.Version { get }
            var webSearch: Ollama.API.Api.WebSearch { get }
            var webFetch: Ollama.API.Api.WebFetch { get }
            var usage: Ollama.API.Api.Usage { get }
            var balance: Ollama.API.Api.Balance { get }
        }
    }
}

extension Ollama.API.Api: HTTP.Interface {}
