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

This preview stays offline. Remove `--dry-run` to send a task to the OpenAI Responses API. API billing applies. Input limits use OpenAI's token counter before each generation and include cached input. Each run or resume starts a new budget.

Starting with 0.2.1, new chats, hosted sessions and runs with a token budget save the call limit. `resume` and `fork` keep a lower saved limit unless you set `--steps` explicitly. For older sessions, specify `--steps` or inspect the default with `--dry-run`.

In chat, select the model with `/model openai gpt-6-luna`. Before sending a task, try `/budget calls 6 input 16000 output 3000` and `/effort low`. Use `/preview TASK` to check the settings offline. `/status` shows usage across runs, including cache activity, reasoning tokens and any context changes the provider reports.

Review tracked files before connecting. Models can read eligible tracked text, including working changes. `--only PATH` limits edits. Sessions store snapshots and conversations locally. `--check 'command'` runs your check in a disposable macOS sandbox and requires a pass before applying. Shell tools are off by default.

## Continue or switch models

Use `/fork` in an editable session to prepare a separate proposal. Choose a model with `/model`, inspect the inherited changes with `/diff` and use `/preview TASK` to see what the first request would include. Press ↑ to edit the task. Submit it to create the new session, or use `/parent` to cancel the draft and restore your previous settings.

The new model can inspect the original snapshot and the proposed edits. Your edit scope and required check carry over. The previous conversation stays separate. To branch immediately with the same model, use `/fork TASK`. When you reopen a chat, Kiln keeps the tighter of your current and saved limits. A different model or different permissions open the session for review only.

You can also preview from the shell. Replace `ID` with a session number from `kiln sessions`.

```sh
kiln resume ID --dry-run "Explain the change"
kiln fork ID --provider openai --model gpt-6-luna --steps 6 \
  --max-input 16000 --max-output 3000 --dry-run "Review the diff"
```

## Codex and other MCP clients

Configure the client to start `kiln mcp` in the Git root you want to share. The client handles the model and its own authentication. Kiln offers tools to read and prepare a proposal. You can limit writes with `--only` and provide a check with `--check` when launching the server. The client receives a proposal ID. Review it locally with `kiln diff ID`, then use `kiln apply ID` or `kiln undo ID`.

This tap distributes the executable and runtime notices. The source repository is private. Version 0.2 starts a separate session history and leaves 0.1 data alone.
