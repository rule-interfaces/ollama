# ollama

Ollama's API, which runs language models on one's own machine, as a typed interface: chat and generate (whole and streamed), embeddings, and the local models (list, show, pull, remove). `Ollama Language Model` gives a served model as a `Language.Model` of language-model, with tools.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ollama", branch: "main")`
- `.product(name: "Ollama", package: "ollama")`
- `.product(name: "Ollama HTTP Client", package: "ollama")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ollama Language Model", package: "ollama")`, which needs `traits: ["LanguageModel"]` on the `.package` line
- `.product(name: "Ollama Test Support", package: "ollama")`

## Use

```swift
let api = Ollama.API(over: Ollama.client(over: network))
let settings = Ollama.Chat.Settings(model: "llama3.2", limit: 1024)
let model = settings.model(over: api.chat)
```

`network` is an `HTTP.Client`. The server is `Ollama.base` (`http://localhost:11434`) unless `client(base:over:)` names another.

A streamed call returns `Ollama.Chunks`, an asynchronous sequence. It ends at the object that says it is done; a stream that stops before it throws `Ollama.Failure.truncated`, and an error object in the middle throws `.failed`. A streamed call that Ollama refuses, as for a model that is not there, throws `.refused` when it is first read.

## Not given

Log probabilities (`logprobs`, `top_logprobs`), the deprecated `context` of generate, the `template` field of a request, images or audio as embedding input, and the other calls of Ollama's API (create, copy, push, blobs, running models, version, web search, the OpenAI and Anthropic compatible endpoints).

Ollama documents its API at https://docs.ollama.com.
