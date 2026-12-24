import Coder
import IETF_RFC_8259
public import JSON

extension Ollama {
    @frozen public struct Body<Value: Ollama.Streamable>: Sendable {
        public let delivery: Ollama.Delivery

        public init(_ delivery: Ollama.Delivery) {
            self.delivery = delivery
        }
    }
}

extension Ollama.Body: JSON.Coding {
    public typealias Input = JSON.Span.Stream

    public typealias Output = Value

    public typealias Buffer = [UInt8]

    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Value {
        let json = try JSON.coder.parse(&input).value
        let sent = json.object?["stream"]?.bool == false ? Ollama.Delivery.whole : .streamed
        guard sent == delivery else {
            throw .typeMismatch(expected: "\(delivery)", got: "\(sent)")
        }
        do throws(Ollama.Decode.Error) {
            return try Value(json: json)
        } catch {
            throw .typeMismatch(expected: "\(Value.self)", got: "\(error)")
        }
    }

    public func serialize(_ output: borrowing Value, into buffer: inout [UInt8]) throws(JSON.Error) {
        var fields = Ollama.Encode.Fields()
        for (key, value) in output.json.object ?? .init() { fields.set(key, value) }
        fields.set("stream", flag: delivery == .streamed)
        JSON.Encode.encode(fields.value, into: &buffer)
    }
}

extension Ollama.Body: Swift.Equatable {}
extension Ollama.Body: Swift.Hashable {}
