public import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON

extension Ollama {
    public struct Chunks<Element: Ollama.Chunk>: Sendable {
        let start: @Sendable () -> Iterator.Next

        init(start: @escaping @Sendable () -> Iterator.Next) {
            self.start = start
        }
    }
}

extension Ollama.Chunks {
    public init<Bytes: AsyncSequence & Sendable>(_ body: Bytes) where Bytes.Element == [Byte] {
        self.init(start: {
            var chunks = body.makeAsyncIterator()
            return { () async throws(Ollama.Failure) -> [Byte]? in
                do {
                    return try await chunks.next(isolation: #isolation)
                } catch {
                    throw .unreachable
                }
            }
        })
    }

    public init(_ chunks: [Element]) {
        self.init(start: {
            var rest = chunks[...]
            return { () async throws(Ollama.Failure) -> [Byte]? in
                guard let chunk = rest.popFirst() else { return nil }
                return try Self.line(chunk)
            }
        })
    }

    init<Bytes: AsyncSequence & Sendable>(
        _ body: Bytes,
        refused status: HTTP.Status
    ) where Bytes.Element == [Byte] {
        self.init(start: {
            var chunks = body.makeAsyncIterator()
            return { () async throws(Ollama.Failure) -> [Byte]? in
                var whole: [Byte] = []
                var error: Ollama.Error?
                do {
                    while let chunk = try await chunks.next(isolation: #isolation) {
                        whole.append(contentsOf: chunk)
                    }
                    error = Ollama.Error.reading(try JSON.coder.parse(whole.span))
                } catch {}
                throw .refused(error, status)
            }
        })
    }

    static func line(_ chunk: Element) throws(Ollama.Failure) -> [Byte] {
        var bytes: [UInt8] = []
        do throws(JSON.Error) {
            try Element.coder.serialize(chunk, into: &bytes)
        } catch {
            throw .unreadable
        }
        bytes.append(0x0A)
        return bytes.map(Byte.init(bitPattern:))
    }
}

extension Ollama.Chunks {
    init<Bytes: AsyncSequence & Sendable>(
        reading response: HTTP.Message.Response<Bytes>
    ) throws(Ollama.Failure) where Bytes.Element == [Byte] {
        let failed = response.status.isClientError || response.status.isServerError
        guard let content = response.content else {
            throw failed ? .refused(nil, response.status) : .unreadable
        }
        if failed {
            self.init(content, refused: response.status)
        } else {
            self.init(content)
        }
    }

    func response() async throws(HTTP.Router.Error) -> HTTP.Router.Response {
        var content: [Byte] = []
        var status = HTTP.Status.ok
        do throws(Ollama.Failure) {
            for try await chunk in self {
                content += try Self.line(chunk)
            }
        } catch {
            do throws(JSON.Error) {
                switch error {
                case .refused(let refusal, let code):
                    status = code
                    content = try refusal.map { refusal throws(JSON.Error) in try refusal.written.map(Byte.init(bitPattern:)) } ?? []

                case .failed(let failure):
                    content += try failure.written.map(Byte.init(bitPattern:))
                    content.append(Byte(bitPattern: 0x0A))

                case .truncated:
                    break

                case .unreachable, .unreadable:
                    throw JSON.Error.typeMismatch(expected: "a reply", got: "no reply")
                }
            } catch {
                throw .unprintable
            }
        }
        return .init(
            status: status,
            headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "application/x-ndjson"))],
            content: content
        )
    }
}

extension Ollama.Chunks: AsyncSequence {
    public typealias Failure = Ollama.Failure

    public func makeAsyncIterator() -> Iterator {
        Iterator(start())
    }
}
