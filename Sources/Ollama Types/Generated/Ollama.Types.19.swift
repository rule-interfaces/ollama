public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioVerboseTextResponse: Hashable, Sendable, JSON.Coded {
        public var task: Ollama.OpenAIAudioVerboseTextResponse.Task
        public var duration: Double
        public var text: String
        public var language: String?
        public var segments: [Ollama.OpenAIAudioVerboseTextResponse.Segments]?

        public init(task: Ollama.OpenAIAudioVerboseTextResponse.Task, duration: Double, text: String, language: String? = nil, segments: [Ollama.OpenAIAudioVerboseTextResponse.Segments]? = nil) {
            self.task = task
            self.duration = duration
            self.text = text
            self.language = language
            self.segments = segments
        }
    }
}

extension Ollama.OpenAIAudioVerboseTextResponse.Task {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transcribe": .transcribe
            case "translate": .translate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transcribe: "transcribe"
        case .translate: "translate"
        case .other(let value): value
        }
    }
}

extension Ollama.OpenAIAudioVerboseTextResponse {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transcribe
        case translate
        case other(String)
    }
}

extension Ollama.OpenAIAudioVerboseTextResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var start: Double
        public var end: Double
        public var text: String

        public init(id: Int64, start: Double, end: Double, text: String) {
            self.id = id
            self.start = start
            self.end = end
            self.text = text
        }
    }
}
