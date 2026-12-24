import Byte
import Ollama
import Testing

@Suite
struct `Ollama.Chunks Tests` {}

extension `Ollama.Chunks Tests` {
    static func chunks(_ parts: [[Byte]]) -> Ollama.Chunks<Ollama.Generate.Response> {
        .init(pieces(parts))
    }

    static func expected() throws -> [Ollama.Generate.Response] {
        try Reference.generateStreamed.map(decode)
    }

    @Test
    func `a stream cut in two at every byte reads the same`() async throws {
        let bytes = body(Reference.generateStreamed)
        let expected = try Self.expected()
        for cut in 0...bytes.count {
            #expect(try await collect(Self.chunks([Array(bytes[..<cut]), Array(bytes[cut...])])) == expected)
        }
        #expect(try await collect(Self.chunks(bytes.map { [$0] })) == expected)
    }

    @Test
    func `a stream that stops at any byte before its last object ends is truncated`() async throws {
        let bytes = body(Reference.generateStreamed)
        for length in bytes.indices.dropLast() {
            await #expect(throws: Ollama.Failure.truncated) {
                _ = try await collect(Self.chunks([Array(bytes[..<length])]))
            }
        }
        #expect(try await collect(Self.chunks([Array(bytes.dropLast())])) == Self.expected())
    }

    @Test
    func `an error in the middle of a stream is thrown after the objects before it, and ends it`() async throws {
        var iterator = Self.chunks([body(Reference.failedStream)]).makeAsyncIterator()
        #expect(try await iterator.next()?.response == " Yes")
        #expect(try await iterator.next()?.response == ".")
        await #expect(throws: Ollama.Failure.failed(.init(message: "an error was encountered while running the model"))) {
            _ = try await iterator.next()
        }
        #expect(try await iterator.next() == nil)
    }

    @Test
    func `carriage returns and blank lines are passed over, and nothing is read after the end`() async throws {
        let text = Reference.generateStreamed.joined(separator: "\r\n\r\n") + "\nnot read\n"
        #expect(try await collect(Self.chunks([[Byte](utf8: text)])) == Self.expected())
    }

    @Test
    func `a line that is no answer is unreadable`() async throws {
        await #expect(throws: Ollama.Failure.unreadable) {
            _ = try await collect(Self.chunks([body(["{}"])]))
        }
    }

    @Test
    func `a pull ends at success and is truncated before it`() async throws {
        let all = Ollama.Chunks<Ollama.Model.Pull.Status>(pieces([body(Reference.pullStreamed)]))
        #expect(try await collect(all).count == 6)
        let short = Ollama.Chunks<Ollama.Model.Pull.Status>(pieces([body(Array(Reference.pullStreamed.dropLast()))]))
        await #expect(throws: Ollama.Failure.truncated) { _ = try await collect(short) }
    }
}
