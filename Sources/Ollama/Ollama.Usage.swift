public import Cardinal
import IETF_RFC_8259
import Product_Macro

extension Ollama {
    @Memberwise
    public struct Usage: Sendable, Hashable {
        public var total: Duration? = nil

        public var load: Duration? = nil

        public var prompt: Phase = .init()

        public var answer: Phase = .init()

        public var cached: Cardinal? = nil
    }
}

extension Ollama.Usage {
    init(_ fields: Ollama.Decode.Fields) throws(Ollama.Decode.Error) {
        self.init(
            total: try fields.nanoseconds("total_duration"),
            load: try fields.nanoseconds("load_duration"),
            prompt: .init(
                tokens: try fields.cardinal("prompt_eval_count"),
                duration: try fields.nanoseconds("prompt_eval_duration")
            ),
            answer: .init(
                tokens: try fields.cardinal("eval_count"),
                duration: try fields.nanoseconds("eval_duration")
            ),
            cached: try fields.cardinal("prompt_eval_cached_count")
        )
    }

    func write(into fields: inout Ollama.Encode.Fields) {
        fields.set("total_duration", nanoseconds: total)
        fields.set("load_duration", nanoseconds: load)
        fields.set("prompt_eval_count", count: prompt.tokens)
        fields.set("prompt_eval_cached_count", count: cached)
        fields.set("prompt_eval_duration", nanoseconds: prompt.duration)
        fields.set("eval_count", count: answer.tokens)
        fields.set("eval_duration", nanoseconds: answer.duration)
    }
}
