import Coder
public import JSON

extension Ollama {
    @frozen public struct Body<Value: Ollama.Streamable>: Sendable {
        @inlinable
        public init() {}
    }
}

extension Ollama.Body: JSON.Coding {
    public typealias Input = JSON.Span.Stream

    public typealias Output = Value

    public typealias Buffer = [UInt8]

    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Value {
        let value = try Value.coder.parse(json: try JSON.coder.parse(&input))
        guard value.stream else { throw .typeMismatch(expected: "a streamed request", got: "stream false") }
        return value
    }

    public func serialize(_ output: borrowing Value, into buffer: inout [UInt8]) throws(JSON.Error) {
        var value = copy output
        value.stream = true
        try Value.coder.serialize(value, into: &buffer)
    }
}

extension Ollama.Body: Swift.Equatable {}
extension Ollama.Body: Swift.Hashable {}
