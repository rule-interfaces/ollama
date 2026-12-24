import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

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
        let body: Ollama.Error?
        do throws(Ollama.Decode.Error) {
            body = try input.content.map { content throws(Ollama.Decode.Error) in
                try Ollama.Error(bytes: content.map(\.bitPattern))
            }
        } catch {
            body = nil
        }
        input.content = nil
        return .refused(body, input.status)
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
        buffer.content = error.bytes.map(Byte.init(bitPattern:))
    }
}

extension Ollama.Failure.Refusal: Swift.Equatable {}
extension Ollama.Failure.Refusal: Swift.Hashable {}
