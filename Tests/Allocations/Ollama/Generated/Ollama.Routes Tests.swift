#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ollama
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OllamaContracts.API.V1.Systemone.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Systemone.Create.route) }
            Self.record("OllamaContracts.API.V1.Chat.Completions.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Chat.Completions.Create.route) }
            Self.record("OllamaContracts.API.V1.Chat.Completions.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Chat.Completions.CreateStream.route) }
            Self.record("OllamaContracts.API.V1.Completions.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Completions.Create.route) }
            Self.record("OllamaContracts.API.V1.Completions.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Completions.CreateStream.route) }
            Self.record("OllamaContracts.API.V1.Responses.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Responses.Create.route) }
            Self.record("OllamaContracts.API.V1.Responses.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Responses.CreateStream.route) }
            Self.record("OllamaContracts.API.V1.Audio.Speech.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Audio.Speech.Create.route) }
            Self.record("OllamaContracts.API.V1.Audio.Transcriptions.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Audio.Transcriptions.Create.route) }
            Self.record("OllamaContracts.API.V1.Audio.Transcriptions.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Audio.Transcriptions.CreateStream.route) }
            Self.record("OllamaContracts.API.V1.Audio.Translations.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Audio.Translations.Create.route) }
            Self.record("OllamaContracts.API.V1.Audio.Translations.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Audio.Translations.CreateStream.route) }
            Self.record("OllamaContracts.API.V1.Models.List.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Models.List.route) }
            Self.record("OllamaContracts.API.V1.Models.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Models.Get.route) }
            Self.record("OllamaContracts.API.V1.Embeddings.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Embeddings.Create.route) }
            Self.record("OllamaContracts.API.V1.Messages.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Messages.Create.route) }
            Self.record("OllamaContracts.API.V1.Messages.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.V1.Messages.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.Generate.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Generate.Create.route) }
            Self.record("OllamaContracts.API.Api.Generate.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Generate.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.Chat.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Chat.Create.route) }
            Self.record("OllamaContracts.API.Api.Chat.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Chat.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.EmbedValue.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.EmbedValue.Create.route) }
            Self.record("OllamaContracts.API.Api.Tags.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Tags.Get.route) }
            Self.record("OllamaContracts.API.Api.Ps.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Ps.Get.route) }
            Self.record("OllamaContracts.API.Api.Show.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Show.Create.route) }
            Self.record("OllamaContracts.API.Api.Create.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Create.Create.route) }
            Self.record("OllamaContracts.API.Api.Create.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Create.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.Blobs.Update.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Blobs.Update.route) }
            Self.record("OllamaContracts.API.Api.Blobs.Head.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Blobs.Head.route) }
            Self.record("OllamaContracts.API.Api.Copy.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Copy.Create.route) }
            Self.record("OllamaContracts.API.Api.Pull.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Pull.Create.route) }
            Self.record("OllamaContracts.API.Api.Pull.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Pull.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.Push.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Push.Create.route) }
            Self.record("OllamaContracts.API.Api.Push.CreateStream.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Push.CreateStream.route) }
            Self.record("OllamaContracts.API.Api.Delete.Delete.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Delete.Delete.route) }
            Self.record("OllamaContracts.API.Api.Version.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Version.Get.route) }
            Self.record("OllamaContracts.API.Api.WebSearch.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.WebSearch.Create.route) }
            Self.record("OllamaContracts.API.Api.WebFetch.Create.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.WebFetch.Create.route) }
            Self.record("OllamaContracts.API.Api.Usage.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Usage.Get.route) }
            Self.record("OllamaContracts.API.Api.Balance.Get.route", expected: 2) { Benchmark.consume(OllamaContracts.API.Api.Balance.Get.route) }
        }
    }
#endif
