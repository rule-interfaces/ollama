public import Cardinal

extension Ollama {
    public enum Prediction: Sendable, Hashable {
        case tokens(Cardinal)

        case unlimited
    }
}

extension Ollama.Prediction {
    init(_ count: Int) throws(Ollama.Decode.Error) {
        guard count != -1 else {
            self = .unlimited
            return
        }
        do throws(Cardinal.Error) {
            self = .tokens(try Cardinal(count))
        } catch {
            throw .mismatch("num_predict")
        }
    }

    var count: Int {
        switch self {
        case .tokens(let count): Int(clamping: count)

        case .unlimited: -1
        }
    }
}
