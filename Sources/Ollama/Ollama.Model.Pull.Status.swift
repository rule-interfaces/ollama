public import Cardinal
public import IETF_RFC_8259
public import NIST_FIPS_180

extension Ollama.Model.Pull {
    public struct Status: Sendable, Hashable {
        public var status: String

        public var digest: NIST.FIPS.`180`.Digest?

        public var total: Cardinal?

        public var completed: Cardinal?

        public init(status: String, digest: NIST.FIPS.`180`.Digest? = nil, total: Cardinal? = nil, completed: Cardinal? = nil) {
            self.status = status
            self.digest = digest
            self.total = total
            self.completed = completed
        }
    }
}

extension Ollama.Model.Pull.Status: Ollama.Chunk {
    public var ends: Bool { status == "success" }

    public init(json: IETF.RFC.`8259`.Value) throws(Ollama.Decode.Error) {
        let fields = try Ollama.Decode.Fields(json, "status")
        self.status = try fields.the("status", fields.string)
        self.digest = try fields.digest("digest", after: "sha256:")
        self.total = try fields.cardinal("total")
        self.completed = try fields.cardinal("completed")
    }

    public var json: IETF.RFC.`8259`.Value {
        var fields = Ollama.Encode.Fields()
        fields.set("status", string: status)
        fields.set("digest", digest: digest, after: "sha256:")
        fields.set("total", count: total)
        fields.set("completed", count: completed)
        return fields.value
    }
}
