public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var chat: Ollama.Chat { get }

            var generate: Ollama.Generate { get }

            var embed: Ollama.Embed { get }

            var models: Ollama.Models { get }
        }
    }
}

extension Ollama.API: HTTP.Interface {}
