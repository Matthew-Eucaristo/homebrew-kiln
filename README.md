# Kiln

Kiln is a terminal coding agent written in Blood for Apple Silicon Macs running macOS 15 or later. It prepares changes in a private snapshot. Review the diff, apply a finished proposal and undo it from the terminal.

```sh
brew tap Matthew-Eucaristo/kiln
brew trust --formula matthew-eucaristo/kiln/kiln
brew install matthew-eucaristo/kiln/kiln
kiln demo
```

The demo works offline. Git and sandbox checks use Apple's Command Line Tools or a selected Xcode app in `/Applications`. Check the selected directory with `xcode-select -p`.

Run `kiln` at the root of a Git checkout for chat. Type `/` for commands, `@` for files or `/model` to pick a provider. Kiln defaults to a local Chat Completions server on port 8080. For Ollama, use `/models ollama` with a local daemon that supports the `:local` suffix.

## Hosted models

Save a key with `kiln auth openai`, `kiln auth anthropic`, `kiln auth gemini` or `kiln auth deepseek`. The hidden prompt writes to macOS Keychain. `kiln auth status` runs offline. Provider environment variables take precedence over Keychain. Use `kiln models openai` to list model IDs with your account.

```sh
kiln run --provider openai --model gpt-6-luna --steps 6 \
  --max-input 16000 --max-output 3000 --dry-run "Explain the failing test"
```

This preview stays offline. Remove `--dry-run` to send a task to the OpenAI Responses API. API billing applies. Input limits use OpenAI's token counter before each generation and include cached input. Token budgets reset on each run or resume.

In chat, select the model with `/model openai gpt-6-luna`. Before sending a task, try `/budget calls 6 input 16000 output 3000` and `/effort low`. Use `/preview TASK` to check the settings offline.

Review tracked files before connecting. Models can read eligible tracked text, including working changes. `--only PATH` limits edits. Sessions store snapshots and conversations locally. `--check 'command'` runs your check in a disposable macOS sandbox and requires a pass before applying. Shell tools are off by default.

## Codex and other MCP clients

Configure the client to start `kiln mcp` in the Git root you want to share. The client handles the model and its own authentication. Kiln offers tools to read and prepare a proposal. You can limit writes with `--only` and provide a check with `--check` when launching the server. The client receives a proposal ID. Review it locally with `kiln diff ID`, then use `kiln apply ID` or `kiln undo ID`.

This tap distributes the executable and runtime notices. The source repository is private. Version 0.2 starts a separate session history and leaves 0.1 data alone.
