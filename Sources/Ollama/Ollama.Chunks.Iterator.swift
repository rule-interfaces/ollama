public import Byte
import IETF_RFC_8259
import Stream

extension Ollama.Chunks {
    public struct Iterator {
        let pull: Next

        var lines = Stream.Lines<Element, Ollama.Failure> { line throws(Ollama.Failure) in
            try Ollama.Chunks<Element>.element(line)
        }

        var pending: [Byte] = []

        var ended = false

        init(_ pull: @escaping Next) {
            self.pull = pull
        }
    }
}

extension Ollama.Chunks.Iterator {
    public typealias Next = () async throws(Ollama.Failure) -> [Byte]?
}

extension Ollama.Chunks.Iterator: AsyncIteratorProtocol {
    public typealias Failure = Ollama.Failure

    public mutating func next() async throws(Ollama.Failure) -> Element? {
        guard !ended else { return nil }
        do throws(Ollama.Failure) {
            let element = try await read()
            ended = element.ends
            return element
        } catch {
            ended = true
            throw error
        }
    }

    private mutating func read() async throws(Ollama.Failure) -> Element {
        while true {
            switch try lines.decode(pending.span) {
            case .message(let message, let consumed):
                pending.removeFirst(consumed)
                return try message.get()

            case .skipped(let consumed) where consumed > 0, .more(let consumed) where consumed > 0:
                pending.removeFirst(consumed)

            case .skipped, .more:
                guard let chunk = try await pull() else { return try last() }
                pending.append(contentsOf: chunk)
            }
        }
    }

    private mutating func last() throws(Ollama.Failure) -> Element {
        do throws(Ollama.Failure) {
            guard let message = try lines.end(pending.span) else { throw .truncated }
            pending = []
            let element = try message.get()
            guard element.ends else { throw .truncated }
            return element
        } catch {
            if case .failed = error { throw error }
            throw .truncated
        }
    }
}

extension Ollama.Chunks {
    static func element(_ line: Swift.Span<Byte>) throws(Ollama.Failure) -> Element {
        var bytes: [UInt8] = []
        bytes.reserveCapacity(line.count)
        for index in line.indices { bytes.append(line[index].bitPattern) }
        let json: IETF.RFC.`8259`.Value
        do throws(Ollama.Decode.Error) {
            json = try Ollama.Decode.parse(bytes.span)
        } catch {
            throw .unreadable
        }
        if json.object?["error"] != nil {
            let error: Ollama.Error
            do throws(Ollama.Decode.Error) {
                error = try Ollama.Error(json: json)
            } catch {
                throw .unreadable
            }
            throw .failed(error)
        }
        do throws(Ollama.Decode.Error) {
            return try Element(json: json)
        } catch {
            throw .unreadable
        }
    }
}
