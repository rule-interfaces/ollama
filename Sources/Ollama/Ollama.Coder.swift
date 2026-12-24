import Coder
public import JSON

extension Ollama {
    @frozen public struct Coder<Value: Ollama.Document>: Sendable {
        @inlinable
        public init() {}
    }
}

extension Ollama.Coder: JSON.Coding {
    public typealias Input = JSON.Span.Stream

    public typealias Output = Value

    public typealias Buffer = [UInt8]

    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Value {
        let json = try JSON.coder.parse(&input)
        do throws(Ollama.Decode.Error) {
            return try Value(json: json.value)
        } catch {
            throw .typeMismatch(expected: "\(Value.self)", got: "\(error)")
        }
    }

    public func serialize(_ output: borrowing Value, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(output.json, into: &buffer)
    }
}
