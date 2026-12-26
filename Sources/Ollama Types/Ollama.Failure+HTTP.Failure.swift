public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_Reply
import HTTP_Router_Stream
public import IETF_RFC_9110
import JSON

extension Ollama.Failure: HTTP.Failure {
    public static var refusal: Refusal { Refusal() }

    public static func unreachable(_ error: any Swift.Error) -> Self {
        error is HTTP.Reply.Stream.Cut ? .truncated : .unreachable
    }

    public static func unreadable(_ error: HTTP.Router.Error) -> Self { .unreadable }

    public static func interrupted(by error: HTTP.Router.Response) -> Self {
        guard let content = error.content else { return .unreadable }
        do throws(JSON.Error) {
            guard let failure = Ollama.Error.reading(try JSON.coder.parse(content.span)) else { return .unreadable }
            return .failed(failure)
        } catch {
            return .unreadable
        }
    }
}
