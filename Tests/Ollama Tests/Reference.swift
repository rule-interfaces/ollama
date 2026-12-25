enum Reference {}

extension Reference {
    static let chatStreaming = #"""
        {"model": "llama3.2", "messages": [{"role": "user", "content": "why is the sky blue?"}]}
        """#

    static let chatStreamed = [
        #"{"model":"llama3.2","created_at":"2023-08-04T08:52:19.385406455-07:00","message":{"role":"assistant","content":"The","images":null},"done":false}"#,
        #"{"model":"llama3.2","created_at":"2023-08-04T19:22:45.499127Z","message":{"role":"assistant","content":""},"done":true,"total_duration":4883583458,"load_duration":1334875,"prompt_eval_count":26,"prompt_eval_duration":342546000,"eval_count":282,"eval_duration":4535599000}"#,
    ]

    static let chatWhole = #"""
        {"model": "llama3.2", "messages": [{"role": "user", "content": "why is the sky blue?"}], "stream": false}
        """#

    static let chatAnswer = #"""
        {"model":"llama3.2","created_at":"2023-12-12T14:13:43.416799Z","message":{"role":"assistant","content":"Hello! How are you today?"},"done":true,"total_duration":5191566416,"load_duration":2154458,"prompt_eval_count":26,"prompt_eval_duration":383809000,"eval_count":298,"eval_duration":4799921000}
        """#

    static let weather = #"""
        {"type":"function","function":{"name":"get_weather","description":"Get the weather in a given city","parameters":{"type":"object","properties":{"city":{"type":"string","description":"The city to get the weather for"}},"required":["city"]}}}
        """#

    static let toolStreaming = #"""
        {"model": "llama3.2", "messages": [{"role": "user", "content": "what is the weather in tokyo?"}], "tools": [\#(weather)], "stream": true}
        """#

    static let toolStreamed = [
        #"{"model":"llama3.2","created_at":"2025-07-07T20:22:19.184789Z","message":{"role":"assistant","content":"","tool_calls":[{"function":{"name":"get_weather","arguments":{"city":"Tokyo"}}}]},"done":false}"#,
        #"{"model":"llama3.2","created_at":"2025-07-07T20:22:19.19314Z","message":{"role":"assistant","content":""},"done_reason":"stop","done":true,"total_duration":182242375,"load_duration":41295167,"prompt_eval_count":169,"prompt_eval_duration":24573166,"eval_count":15,"eval_duration":115959084}"#,
    ]

    static let history = #"""
        {"model": "llama3.2", "messages": [{"role": "user", "content": "what is the weather in Toronto?"}, {"role": "assistant", "content": "", "tool_calls": [{"function": {"name": "get_weather", "arguments": {"city": "Toronto"}}}]}, {"role": "tool", "content": "11 degrees celsius", "tool_name": "get_weather"}], "stream": false, "tools": [\#(weather)]}
        """#

    static let structured = #"""
        {"model": "llama3.1", "messages": [{"role": "user", "content": "Ollama is 22 years old and busy saving the world. Return a JSON object with the age and availability."}], "stream": false, "format": {"type": "object", "properties": {"age": {"type": "integer"}, "available": {"type": "boolean"}}, "required": ["age", "available"]}, "options": {"temperature": 0}}
        """#

    static let generate = #"""
        {"model": "gemma4", "prompt": "Why is the sky blue?", "options": {"temperature": 0.8, "top_p": 0.9, "seed": 42}}
        """#

    static let thinking = #"""
        {"model": "gpt-oss", "prompt": "What is 1+1?", "think": "low", "stream": false}
        """#

    static let generateAnswer = #"""
        {"model":"llama3.1:8b","created_at":"2024-12-06T00:48:09.983619Z","response":"{\n  \"age\": 22,\n  \"available\": true\n}","done":true,"done_reason":"stop","context":[1,2,3],"total_duration":1075509083,"load_duration":567678166,"prompt_eval_count":28,"prompt_eval_duration":236000000,"eval_count":16,"eval_duration":269000000}
        """#

    static let generateStreamed = [
        #"{"model":"gemma4","created_at":"2025-10-26T17:21:21.196249Z","response":" Yes","done":false}"#,
        #"{"model":"gemma4","created_at":"2025-10-26T17:21:21.207235Z","response":".","done":false}"#,
        #"{"model":"gemma4","created_at":"2025-10-26T17:21:21.219166Z","response":"","done":true,"done_reason":"stop"}"#,
    ]

    static let failedStream = [
        #"{"model":"gemma4","created_at":"2025-10-26T17:21:21.196249Z","response":" Yes","done":false}"#,
        #"{"model":"gemma4","created_at":"2025-10-26T17:21:21.207235Z","response":".","done":false}"#,
        #"{"error":"an error was encountered while running the model"}"#,
    ]

    static let embed = #"""
        {"model": "all-minilm", "input": "Why is the sky blue?"}
        """#

    static let embedMany = #"""
        {"model": "all-minilm", "input": ["Why is the sky blue?", "Why is the grass green?"]}
        """#

    static let embedAnswer = #"""
        {"model":"all-minilm","embeddings":[[0.010071029,-0.0017594862,0.05007221]],"total_duration":14143917,"load_duration":1019500,"prompt_eval_count":8}
        """#

    static let list = #"""
        {"models": [{"name": "deepseek-r1:latest", "model": "deepseek-r1:latest", "modified_at": "2025-05-10T08:06:48.639712648-07:00", "size": 4683075271, "digest": "0a8c266910232fd3291e71e5ba1e058cc5af9d411192cf88b6d30e92b6e73163", "details": {"parent_model": "", "format": "gguf", "family": "qwen2", "families": ["qwen2"], "parameter_size": "7.6B", "quantization_level": "Q4_K_M"}}]}
        """#

    static let show = #"""
        {"model": "llava"}
        """#

    static let information = #"""
        {"modelfile":"FROM llava:latest","parameters":"num_keep 24","template":"{{ .Prompt }}","license":"MIT License...","licenses":["MIT License..."],"details":{"parent_model":"","format":"gguf","family":"llama","families":["llama"],"parameter_size":"8.0B","quantization_level":"Q4_0"},"model_info":{"general.architecture":"llama","llama.context_length":8192,"tokenizer.ggml.tokens":[]},"capabilities":["completion","vision"],"thinking":{"values":[false,"low","high"],"default":"low"}}
        """#

    static let pull = #"""
        {"model": "llama3.2"}
        """#

    static let pullStreamed = [
        #"{"status":"pulling manifest"}"#,
        #"{"status":"pulling bc07c81de745","digest":"sha256:bc07c81de745696fdf5afca05e065818a8149fb0c77266fb584d9b2cba3711ab","total":2142590208,"completed":241970}"#,
        #"{"status":"verifying sha256 digest"}"#,
        #"{"status":"writing manifest"}"#,
        #"{"status":"removing any unused layers"}"#,
        #"{"status":"success"}"#,
    ]

    static let removal = #"""
        {"model": "llama3:13b"}
        """#
}

extension Reference {
    static let toolResult = #"""
        {"model": "llama3.2", "stream": false, "messages": [{"role": "assistant", "content": "", "thinking": "I need the weather.", "tool_calls": [{"id": "call_1", "function": {"name": "get_weather", "arguments": {"city": "Toronto"}}}]}, {"role": "tool", "content": "11 degrees celsius", "tool_name": "get_weather"}]}
        """#

    static let modelfile = #"""
        {"modelfile":"FROM llava:latest"}
        """#

    static let searching = #"""
        {"query": "What is Ollama?"}
        """#
}
