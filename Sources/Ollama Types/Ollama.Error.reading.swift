import JSON

extension Ollama.Error {
    package static func reading(_ json: JSON) -> Self? {
        let error = json["error"]
        guard !error.isNull, let message = text(error.isObject ? error["message"] : error) else { return nil }
        return Self(message: message)
    }

    private static func text(_ json: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }

    var written: [UInt8] {
        get throws(JSON.Error) {
            var bytes: [UInt8] = []
            try JSON.coder.serialize(JSON(["error": .string(message)]), into: &bytes)
            return bytes
        }
    }
}
