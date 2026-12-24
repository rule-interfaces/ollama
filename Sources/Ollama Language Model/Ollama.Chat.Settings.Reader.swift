#if LanguageModel
    import Language_Model
    import Ollama

    extension Ollama.Chat.Settings {
        struct Reader {
            var chunks: Ollama.Chunks<Ollama.Chat.Response>.Iterator
            var uses = 0

            init(_ chunks: Ollama.Chunks<Ollama.Chat.Response>) {
                self.chunks = chunks.makeAsyncIterator()
            }
        }
    }

    extension Ollama.Chat.Settings.Reader {
        mutating func next() async throws(Language.Model.Error) -> Language.Model.Reply? {
            while let response = try await chunk() {
                let piece = Ollama.Chat.Settings.piece(response, after: uses)
                uses += piece.uses.count
                if !piece.text.isEmpty || !piece.uses.isEmpty || piece.tokens != nil { return piece }
            }
            return nil
        }

        private mutating func chunk() async throws(Language.Model.Error) -> Ollama.Chat.Response? {
            do throws(Ollama.Failure) {
                return try await chunks.next()
            } catch {
                throw Ollama.Chat.Settings.failure(error)
            }
        }
    }
#endif
