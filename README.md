# ollama

Ollama's API, which runs language models on one's own machine, as a typed interface: every operation of Ollama's description, streamed chat, generate, create, pull and push, and `Ollama Language Model`, which gives a served model as a `Language.Model` of language-model, with tools.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

The API description in `Tests/Fixtures/openapi.yaml` keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/ollama-api", branch: "main")`
- `.product(name: "Ollama", package: "ollama-api")`
- `.product(name: "Ollama HTTP Client", package: "ollama-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ollama Language Model", package: "ollama-api")`, which needs `traits: ["LanguageModel"]` on the `.package` line
- `.product(name: "Ollama Test Support", package: "ollama-api")`

## Use

```swift
let http = try Ollama.client(over: network)
let ollama = Ollama.API(over: http)

let models = try await ollama.api.tags.get()
let answer = try await ollama.api.chat.create(.init(model: "llama3.2", messages: messages))
let pieces = try await ollama.api.chat.createStream(.init(model: "llama3.2", messages: messages))

let settings = Ollama.Settings(model: "llama3.2", limit: 1024)
let model = settings.model(over: ollama)
```

`network` is an `HTTP.Client`. The server is `Ollama.base` (`http://localhost:11434`) unless `client(base:over:)` names another. Web search, web fetch, usage and balance go to `https://ollama.com`, which needs `client(key:over:)`.

Ollama's server streams unless told otherwise, so `create` sends `stream`: false and `createStream` sends true; no request says it.

A streamed call returns `HTTP.Stream`, an asynchronous sequence of typed parts: `chat`, `generate`, `create`, `pull` and `push` under `api`, and `chat.completions`, `completions`, `responses`, `audio.transcriptions`, `audio.translations` and `messages` under `v1`. It ends at the part that says it is done; a stream that stops before it throws `Ollama.Failure.truncated`, and an error object in the middle throws `.failed`. A streamed call that Ollama refuses, as for a model that is not there, throws `.refused` at the call.

The part types of the `/v1` streams are not in Ollama's description: they are stated in `Tests/Fixtures/profile.json` from Ollama's source (`openai/openai.go`, `openai/responses.go`, `server/transcription.go`, `anthropic/anthropic.go`) at the pinned commit.

## Description

`Sources/Ollama/Generated` and `Sources/Ollama Types/Generated` are written from Ollama's `docs/openapi.yaml` (MIT), pinned in `Tests/Fixtures`, with the corrections in `Tests/Fixtures/profile.json`:

`swift run --traits Generator "Ollama Generator" generate --description Tests/Fixtures/openapi.yaml`
