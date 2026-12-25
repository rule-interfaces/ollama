public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Ollama.API.V1 {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var speech: Ollama.API.V1.Audio.Speech { get }
            var transcriptions: Ollama.API.V1.Audio.Transcriptions { get }
            var translations: Ollama.API.V1.Audio.Translations { get }
        }
    }
}

extension Ollama.API.V1.Audio: HTTP.Interface {}
