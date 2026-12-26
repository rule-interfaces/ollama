import Byte
import HTTP
import HTTP_Router
import IETF_RFC_8259
import IETF_RFC_9110
import JSON
import Ollama
import Testing

#if HTTPClient
    import HTTP_Client
#endif

func value(_ text: String) throws -> IETF.RFC.`8259`.Value {
    try text.utf8.span.bytes { bytes in try IETF.RFC.`8259`.Decode.parse(bytes) }
}

func canonical(_ value: IETF.RFC.`8259`.Value) -> IETF.RFC.`8259`.Value {
    switch value {
    case .number(let number): IETF.RFC.`8259`.Value(floatLiteral: number.double)

    case .array(let array): .array(.init(array.map(canonical)))

    case .object(let object):
        .object(.init(object.map { (key: $0.key, value: canonical($0.value)) }.sorted { $0.key < $1.key }))

    default: value
    }
}

func decode<Document: JSON.Coded>(_ text: String) throws -> Document {
    try Document.coder.parse(json: JSON(value(text)))
}

func encoded<Document: JSON.Coded>(_ document: Document) throws -> String {
    var bytes: [UInt8] = []
    try Document.coder.serialize(document, into: &bytes)
    return String(decoding: bytes, as: UTF8.self)
}

func content(_ request: HTTP.Router.Request) -> String {
    String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
}

func body(_ lines: [String]) -> [Byte] {
    [Byte](utf8: lines.map { $0 + "\n" }.joined())
}

func pieces(_ chunks: [[Byte]]) -> AsyncStream<[Byte]> {
    AsyncStream<[Byte]> { continuation in
        for chunk in chunks { continuation.yield(chunk) }
        continuation.finish()
    }
}

func collect<Parts: AsyncSequence>(_ parts: Parts) async throws(Parts.Failure) -> [Parts.Element] {
    var elements: [Parts.Element] = []
    var iterator = parts.makeAsyncIterator()
    while let element = try await iterator.next(isolation: #isolation) { elements.append(element) }
    return elements
}

#if HTTPClient
    func client(status: IETF.RFC.`9110`.Status = .ok, _ chunks: [[Byte]]) -> HTTP.Client {
        HTTP.Client(
            streaming: .answered { _ in
                IETF.RFC.`9110`.Message.Response(status: status, content: HTTP.Client.Body(chunks: chunks))
            }
        )
    }
#endif
