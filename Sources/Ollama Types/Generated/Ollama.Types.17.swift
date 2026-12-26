public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesStreamEvent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sequenceNumber: Int64
        public var response: Ollama.OpenAIResponsesResponse?
        public var outputIndex: Int64?
        public var itemId: String?
        public var contentIndex: Int64?
        public var summaryIndex: Int64?
        public var delta: String?
        public var text: String?
        public var arguments: String?
        public var item: JSON?
        public var part: JSON?

        public init(
            type: String,
            sequenceNumber: Int64,
            response: Ollama.OpenAIResponsesResponse? = nil,
            outputIndex: Int64? = nil,
            itemId: String? = nil,
            contentIndex: Int64? = nil,
            summaryIndex: Int64? = nil,
            delta: String? = nil,
            text: String? = nil,
            arguments: String? = nil,
            item: JSON? = nil,
            part: JSON? = nil
        ) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.response = response
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.contentIndex = contentIndex
            self.summaryIndex = summaryIndex
            self.delta = delta
            self.text = text
            self.arguments = arguments
            self.item = item
            self.part = part
        }
    }
}
