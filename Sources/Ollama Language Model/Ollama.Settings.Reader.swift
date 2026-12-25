#if LanguageModel
    import Language_Model
    import Ollama

    extension Ollama.Settings {
        struct Reader {
            var chunks: Ollama.Chunks<Ollama.ChatResponse>.Iterator
            var uses = 0

            init(_ chunks: Ollama.Chunks<Ollama.ChatResponse>) {
                self.chunks = chunks.makeAsyncIterator()
            }
        }
    }

    extension Ollama.Settings.Reader {
        mutating func next() async throws(Language.Model.Error) -> Language.Model.Reply? {
            while let response = try await chunk() {
                let piece = Ollama.Settings.piece(response, after: uses)
                uses += piece.uses.count
                if !piece.text.isEmpty || !piece.uses.isEmpty || piece.tokens != nil { return piece }
            }
            return nil
        }

        private mutating func chunk() async throws(Language.Model.Error) -> Ollama.ChatResponse? {
            do throws(Ollama.Failure) {
                return try await chunks.next()
            } catch {
                throw Ollama.Settings.failure(error)
            }
        }
    }
#endif
