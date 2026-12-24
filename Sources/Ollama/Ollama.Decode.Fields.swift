import Byte
import Cardinal
import IETF_RFC_3339
import IETF_RFC_3986
import IETF_RFC_8259
import NIST_FIPS_180

extension Ollama.Decode {
    struct Fields {
        let object: IETF.RFC.`8259`.Object

        init(_ value: IETF.RFC.`8259`.Value, _ name: String) throws(Ollama.Decode.Error) {
            guard let object = value.object else { throw .mismatch(name) }
            self.object = object
        }
    }
}

extension Ollama.Decode.Fields {
    subscript(_ key: String) -> IETF.RFC.`8259`.Value? {
        guard let value = object[key], !value.isNull else { return nil }
        return value
    }

    func required(_ key: String) throws(Ollama.Decode.Error) -> IETF.RFC.`8259`.Value {
        guard let value = self[key] else { throw .missing(key) }
        return value
    }

    func string(_ key: String) throws(Ollama.Decode.Error) -> String? {
        guard let value = self[key] else { return nil }
        guard let string = value.string else { throw .mismatch(key) }
        return string
    }

    func bool(_ key: String) throws(Ollama.Decode.Error) -> Bool? {
        guard let value = self[key] else { return nil }
        guard let bool = value.bool else { throw .mismatch(key) }
        return bool
    }

    func int(_ key: String) throws(Ollama.Decode.Error) -> Int? {
        guard let value = self[key] else { return nil }
        guard let int = value.number?.int else { throw .mismatch(key) }
        return int
    }

    func double(_ key: String) throws(Ollama.Decode.Error) -> Double? {
        guard let value = self[key] else { return nil }
        guard let number = value.number else { throw .mismatch(key) }
        return number.double
    }

    func cardinal(_ key: String) throws(Ollama.Decode.Error) -> Cardinal? {
        guard let int = try int(key) else { return nil }
        do throws(Cardinal.Error) {
            return try Cardinal(int)
        } catch {
            throw .mismatch(key)
        }
    }

    func nanoseconds(_ key: String) throws(Ollama.Decode.Error) -> Duration? {
        try int(key).map { Duration.nanoseconds($0) }
    }

    func digest(_ key: String, after prefix: String = "") throws(Ollama.Decode.Error) -> NIST.FIPS.`180`.Digest? {
        guard let string = try string(key) else { return nil }
        guard string.hasPrefix(prefix), let digest = NIST.FIPS.`180`.Digest(hex: String(string.dropFirst(prefix.count))) else {
            throw .mismatch(key)
        }
        return digest
    }

    func date(_ key: String) throws(Ollama.Decode.Error) -> IETF.RFC.`3339`.DateTime? {
        guard let string = try string(key) else { return nil }
        guard let date = IETF.RFC.`3339`.DateTime(rawValue: string) else { throw .mismatch(key) }
        return date
    }

    func address(_ key: String) throws(Ollama.Decode.Error) -> IETF.RFC.`3986`.URI? {
        guard let string = try string(key) else { return nil }
        do throws(IETF.RFC.`3986`.Error) {
            return try IETF.RFC.`3986`.URI(string)
        } catch {
            throw .mismatch(key)
        }
    }

    func array(_ key: String) throws(Ollama.Decode.Error) -> IETF.RFC.`8259`.Array? {
        guard let value = self[key] else { return nil }
        guard let array = value.array else { throw .mismatch(key) }
        return array
    }

    func strings(_ key: String) throws(Ollama.Decode.Error) -> [String]? {
        guard let array = try array(key) else { return nil }
        var strings: [String] = []
        strings.reserveCapacity(array.count)
        for element in array {
            guard let string = element.string else { throw .mismatch(key) }
            strings.append(string)
        }
        return strings
    }

    func list<Element: Ollama.Document>(
        _ key: String,
        of _: Element.Type
    ) throws(Ollama.Decode.Error) -> [Element]? {
        guard let array = try array(key) else { return nil }
        var elements: [Element] = []
        elements.reserveCapacity(array.count)
        for element in array { elements.append(try Element(json: element)) }
        return elements
    }

    func document<Value: Ollama.Document>(
        _ key: String,
        of _: Value.Type
    ) throws(Ollama.Decode.Error) -> Value? {
        guard let value = self[key] else { return nil }
        return try Value(json: value)
    }

    func the<T>(
        _ key: String,
        _ read: (String) throws(Ollama.Decode.Error) -> T?
    ) throws(Ollama.Decode.Error) -> T {
        guard let value = try read(key) else { throw .missing(key) }
        return value
    }
}
