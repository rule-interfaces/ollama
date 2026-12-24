public import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110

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
        let lines = chunks.map(Self.line)
        self.init(start: {
            var rest = lines[...]
            return { () async throws(Ollama.Failure) -> [Byte]? in rest.popFirst() }
        })
    }

    init<Bytes: AsyncSequence & Sendable>(
        _ body: Bytes,
        refused status: HTTP.Status
    ) where Bytes.Element == [Byte] {
        self.init(start: {
            var chunks = body.makeAsyncIterator()
            return { () async throws(Ollama.Failure) -> [Byte]? in
                var whole: [UInt8] = []
                do {
                    while let chunk = try await chunks.next(isolation: #isolation) {
                        whole.append(contentsOf: chunk.lazy.map(\.bitPattern))
                    }
                } catch {
                    throw .refused(nil, status)
                }
                let body: Ollama.Error?
                do throws(Ollama.Decode.Error) {
                    body = try Ollama.Error(bytes: whole)
                } catch {
                    body = nil
                }
                throw .refused(body, status)
            }
        })
    }

    static func line(_ chunk: Element) -> [Byte] {
        var line = chunk.bytes.map(Byte.init(bitPattern:))
        line.append(Byte(bitPattern: 0x0A))
        return line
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
                content += Self.line(chunk)
            }
        } catch {
            switch error {
            case .refused(let refusal, let code):
                status = code
                content = refusal.map { $0.bytes.map(Byte.init(bitPattern:)) } ?? []

            case .failed(let failure):
                content += failure.bytes.map(Byte.init(bitPattern:))
                content.append(Byte(bitPattern: 0x0A))

            case .truncated:
                break

            case .unreachable, .unreadable:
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
