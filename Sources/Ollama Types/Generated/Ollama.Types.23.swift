public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIEmbeddingList: Hashable, Sendable, JSON.Coded {
        public let object: Ollama.OpenAIEmbeddingList.Object
        public var data: [Ollama.OpenAIEmbeddingList.Data]
        public var model: String
        public var usage: Ollama.OpenAIEmbeddingList.Usage

        public init(data: [Ollama.OpenAIEmbeddingList.Data], model: String, usage: Ollama.OpenAIEmbeddingList.Usage) {
            self.data = data
            self.model = model
            self.usage = usage
            self.object = .list
        }

        private init(object: Ollama.OpenAIEmbeddingList.Object, data: [Ollama.OpenAIEmbeddingList.Data], model: String, usage: Ollama.OpenAIEmbeddingList.Usage) {
            self.object = object
            self.data = data
            self.model = model
            self.usage = usage
        }
    }
}

extension Ollama.OpenAIEmbeddingList.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAIEmbeddingList.Data.Object {
    public var description: String { rawValue }
}

extension Ollama.OpenAIEmbeddingList.Data.Embedding {
    public static var coder: Ollama.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isString { return .text(try IETF.RFC.`4648`.Base64.Bytes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .text(let value): try IETF.RFC.`4648`.Base64.Bytes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Ollama.OpenAIEmbeddingList.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}

extension Ollama.OpenAIEmbeddingList.Data {
    public enum Embedding: Hashable, Sendable, JSON.Coded {
        indirect case list([Double])
        indirect case text(IETF.RFC.`4648`.Base64.Bytes)
        case other(JSON)
    }
}

extension Ollama.OpenAIEmbeddingList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Ollama.OpenAIEmbeddingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: Ollama.OpenAIEmbeddingList.Data.Object
        public var index: Int64
        public var embedding: Ollama.OpenAIEmbeddingList.Data.Embedding

        public init(index: Int64, embedding: Ollama.OpenAIEmbeddingList.Data.Embedding) {
            self.index = index
            self.embedding = embedding
            self.object = .embedding
        }

        private init(object: Ollama.OpenAIEmbeddingList.Data.Object, index: Int64, embedding: Ollama.OpenAIEmbeddingList.Data.Embedding) {
            self.object = object
            self.index = index
            self.embedding = embedding
        }
    }
}

extension Ollama.OpenAIEmbeddingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(promptTokens: Int64, totalTokens: Int64) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}
