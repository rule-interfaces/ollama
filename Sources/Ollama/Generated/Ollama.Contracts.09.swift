public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OllamaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var speech: OllamaContracts.API.V1.Audio.Speech { get }
            var transcriptions: OllamaContracts.API.V1.Audio.Transcriptions { get }
            var translations: OllamaContracts.API.V1.Audio.Translations { get }
        }
    }
}

extension OllamaContracts.API.V1.Audio: HTTP.Interface {}
