import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Ollama.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Ollama.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Ollama.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Ollama.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var error: Ollama.Error?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                error = Ollama.Error.reading(try JSON.coder.parse(content.span))
            } catch {}
        }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: Ollama.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        do throws(JSON.Error) {
            buffer.content = try error.written.map(Byte.init(bitPattern:))
        } catch {
            throw .unprintable
        }
    }
}

extension Ollama.Failure.Refusal: Swift.Equatable {}
extension Ollama.Failure.Refusal: Swift.Hashable {}
