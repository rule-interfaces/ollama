import Byte
import Cardinal
import IETF_RFC_3339
import IETF_RFC_8259
import NIST_FIPS_180

extension Ollama.Encode {
    struct Fields {
        var elements: [(key: String, value: IETF.RFC.`8259`.Value)] = []
    }
}

extension Ollama.Encode.Fields {
    var value: IETF.RFC.`8259`.Value { .object(.init(elements)) }

    mutating func set(_ key: String, _ value: IETF.RFC.`8259`.Value?) {
        guard let value else { return }
        elements.append((key, value))
    }

    mutating func set(_ key: String, string value: String?) {
        set(key, value.map(IETF.RFC.`8259`.Value.string))
    }

    mutating func set(_ key: String, flag value: Bool?) {
        set(key, value.map(IETF.RFC.`8259`.Value.bool))
    }

    mutating func set(_ key: String, integer value: Int?) {
        set(key, value.map { .number(.init($0)) })
    }

    mutating func set(_ key: String, number value: Double?) {
        set(key, value.flatMap { IETF.RFC.`8259`.Number($0) }.map { .number($0) })
    }

    mutating func set(_ key: String, count value: Cardinal?) {
        set(key, value.map { .number(.init(UInt($0))) })
    }

    mutating func set(_ key: String, nanoseconds value: Duration?) {
        guard let value else { return }
        let (seconds, attoseconds) = value.components
        set(key, integer: Int(seconds) * 1_000_000_000 + Int(attoseconds / 1_000_000_000))
    }

    mutating func set(_ key: String, digest value: NIST.FIPS.`180`.Digest?, after prefix: String = "") {
        set(key, string: value.map { prefix + $0.hex })
    }

    mutating func set(_ key: String, date value: IETF.RFC.`3339`.DateTime?) {
        set(key, string: value?.description)
    }

    mutating func set(_ key: String, strings value: [String]?) {
        set(key, value.map { .array(.init($0.map(IETF.RFC.`8259`.Value.string))) })
    }

    mutating func set<Element: Ollama.Document>(_ key: String, list value: [Element]?) {
        set(key, value.map { .array(.init($0.map(\.json))) })
    }
}
