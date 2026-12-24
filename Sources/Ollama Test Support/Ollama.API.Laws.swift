public import Ollama

extension Ollama.API {
    @frozen
    public enum Laws {}
}

extension Ollama.API.Laws {
    public static func reads(_ call: Ollama.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Ollama.API.router)
    }
}
