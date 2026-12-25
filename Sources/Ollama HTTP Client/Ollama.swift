#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_9110
    public import Ollama

    extension Ollama {
        public static let base = IETF.RFC.`3986`.URI(unchecked: "http://localhost:11434")

        public static func client(
            base: IETF.RFC.`3986`.URI = Ollama.base,
            key: Ollama.Key? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            var authorization: IETF.RFC.`9110`.Field.Value?
            if let key { authorization = try .init(key.authorization) }
            return client.prepared { [authorization] request throws(HTTP.Client.Error) in
                var request = request
                if case .origin(let path, let query) = request.target {
                    let prefix = base.path.segments.filter { !$0.isEmpty }
                    do {
                        let joined = try IETF.RFC.`3986`.URI.Path(segments: prefix + path)
                        request.target = .resource(try base.settingPath(joined).settingQuery(query))
                    } catch {
                        throw .malformed
                    }
                }
                if let authorization, case .resource(let resource) = request.target, resource.host == .registeredName("ollama.com") {
                    request.headers.append(IETF.RFC.`9110`.Field(name: .init(unchecked: "Authorization"), value: authorization))
                }
                return request
            }
        }
    }
#endif
