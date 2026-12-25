public import Cardinal
public import IETF_RFC_8259
import Product_Macro

extension Ollama {
    @Memberwise
    public struct Options: Sendable, Hashable {
        public var seed: Int64? = nil

        public var temperature: Double? = nil

        public var candidates: Cardinal? = nil

        public var nucleus: Double? = nil

        public var floor: Double? = nil

        public var stop: [String]? = nil

        public var context: Cardinal? = nil

        public var prediction: Ollama.Prediction? = nil

        public var others: IETF.RFC.`8259`.Object = .init()
    }
}

extension Ollama.Options: Ollama.Document {
    private static let named: Set<String> = [
        "seed", "temperature", "top_k", "top_p", "min_p", "stop", "num_ctx", "num_predict",
    ]

    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "options")
        self.seed = try fields.int("seed").map(Int64.init)
        self.temperature = try fields.double("temperature")
        self.candidates = try fields.cardinal("top_k")
        self.nucleus = try fields.double("top_p")
        self.floor = try fields.double("min_p")
        if let stop = fields["stop"]?.string {
            self.stop = [stop]
        } else {
            self.stop = try fields.strings("stop")
        }
        self.context = try fields.cardinal("num_ctx")
        self.prediction = try fields.int("num_predict").map { count throws(Ollama.Decode.Error) in try Ollama.Prediction(count) }
        var others: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        for (key, value) in fields.object where !Self.named.contains(key) { others.append((key, value)) }
        self.others = .init(others)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("seed", integer: seed.map { Int($0) })
        fields.set("temperature", number: temperature)
        fields.set("top_k", count: candidates)
        fields.set("top_p", number: nucleus)
        fields.set("min_p", number: floor)
        fields.set("stop", strings: stop)
        fields.set("num_ctx", count: context)
        fields.set("num_predict", integer: prediction?.count)
        for (key, value) in others { fields.set(key, value) }
        return fields.value
    }
}
