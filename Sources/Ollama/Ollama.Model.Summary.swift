public import Cardinal
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_8259
public import NIST_FIPS_180

extension Ollama.Model {
    public struct Summary: Sendable, Hashable {
        public var name: String

        public var model: String?

        public var upstream: String?

        public var origin: IETF.RFC.`3986`.URI?

        public var modified: IETF.RFC.`3339`.DateTime?

        public var size: Cardinal?

        public var digest: NIST.FIPS.`180`.Digest?

        public var details: Details?

        public init(
            name: String,
            model: String? = nil,
            upstream: String? = nil,
            origin: IETF.RFC.`3986`.URI? = nil,
            modified: IETF.RFC.`3339`.DateTime? = nil,
            size: Cardinal? = nil,
            digest: NIST.FIPS.`180`.Digest? = nil,
            details: Details? = nil
        ) {
            self.name = name
            self.model = model
            self.upstream = upstream
            self.origin = origin
            self.modified = modified
            self.size = size
            self.digest = digest
            self.details = details
        }
    }
}

extension Ollama.Model.Summary: Ollama.Document {
    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "models")
        self.name = try fields.the("name", fields.string)
        self.model = try fields.string("model")
        self.upstream = try fields.string("remote_model")
        self.origin = try fields.address("remote_host")
        self.modified = try fields.date("modified_at")
        self.size = try fields.cardinal("size")
        self.digest = try fields.digest("digest")
        self.details = try fields.document("details", of: Ollama.Model.Details.self)
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("name", string: name)
        fields.set("model", string: model)
        fields.set("remote_model", string: upstream)
        fields.set("remote_host", string: origin?.value)
        fields.set("modified_at", date: modified)
        fields.set("size", count: size)
        fields.set("digest", digest: digest)
        fields.set("details", details?.json)
        return fields.value
    }
}
