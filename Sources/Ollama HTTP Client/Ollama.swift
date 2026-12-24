#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import Ollama

    extension Ollama {
        public static let base = IETF.RFC.`3986`.URI(unchecked: "http://localhost:11434")

        public static func client(
            base: IETF.RFC.`3986`.URI = Ollama.base,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client.prepared { request throws(HTTP.Client.Error) in
                guard case .origin(let path, let query) = request.target else { throw .malformed }
                let prefix = (base.path?.segments ?? []).filter { !$0.isEmpty }
                var request = request
                do {
                    let joined = try IETF.RFC.`3986`.URI.Path(segments: prefix + path)
                    request.target = .resource(try base.settingPath(joined).settingQuery(query))
                } catch {
                    throw .malformed
                }
                return request
            }
        }
    }
#endif
