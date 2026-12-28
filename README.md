# Kiln

Kiln is a terminal coding agent written in Blood for Apple Silicon Macs running macOS 15 or later. It prepares changes in a private snapshot. Review the diff, apply a finished proposal and undo it from the terminal.

```sh
brew tap Matthew-Eucaristo/kiln
brew trust --formula matthew-eucaristo/kiln/kiln
brew install matthew-eucaristo/kiln/kiln
kiln demo
```

The demo works offline. Git and sandbox checks use Apple's Command Line Tools or a selected Xcode app in `/Applications`. Check the selected directory with `xcode-select -p`.

Run `kiln` from a checkout, a source subdirectory or a folder containing multiple projects. The full-screen editor starts with a local Chat Completions endpoint selected on port 8080. It does not start a model server. Type `/` for commands, `@` for files or `/model` to pick a provider. Use `/models ollama` with a local daemon that supports the `:local` suffix.

Open a draft with `kiln chat "Explain the failing test"`. Edit it before pressing Enter. Ctrl+J inserts a line, Ctrl+R finds past tasks in this terminal and Page Up or Page Down scrolls. Use `/clear` to clear the screen, `/new` to start a conversation or `/quit` to exit. For shell scrollback, run `kiln --inline`.

After an offline or failed request, open `/model`, select a model and press ↑ to recall your task. Enter sends it. Switching with pending edits opens a separate fork draft. Kiln never resends the task automatically. Ctrl+O toggles tool activity without disturbing the draft. Use `/details` for a transcript of tool excerpts and any provider-supplied reasoning summaries.

## Projects and worktrees

Outside Git, a conversation can start without a repository. File tools discover child checkouts and linked worktrees as needed. They read eligible tracked files, including working changes. The catalog stays fixed after discovery. Each checkout is captured when first accessed. A cross-project search opens all matching workspace snapshots under the shared size limits. Start a new conversation to refresh them.

Use `/projects` to select one checkout or `/project .` to return to the launch location. `/workspace` opens read-only browsing from that location, including when it is a Git checkout. To edit, select one checkout first. Scope and paths are relative to its root. Discovery excludes hidden folders, links, common build directories and private stores. Open a narrower directory to browse projects under your home folder.

```sh
kiln projects --json
kiln run --workspace --dry-run "Compare service configuration"
kiln run --project services/api --dry-run "Inspect the tests"
```

## Hosted models

Open `kiln auth` or type `/auth` in chat. Choose OpenAI, Anthropic, Gemini or DeepSeek, paste a key into the hidden field and press Enter to review. Press S to save or replace the key in macOS Keychain. Esc discards the entry. You can also use a direct prompt such as `kiln auth openai`. Provider environment variables take precedence. Check setup offline with `kiln auth status` or fetch IDs from your account with `kiln models openai`.

```sh
kiln run --provider openai --model gpt-6-luna --steps 6 \
  --max-input 16000 --max-output 3000 --dry-run "Explain the failing test"
```

This preview stays offline. Remove `--dry-run` to send a task to the OpenAI Responses API. API billing applies. Input limits use OpenAI's token counter before each generation and include cached input. Each run or resume starts a new budget.

Starting with 0.2.1, new chats, hosted sessions and runs with a token budget save the call limit. `resume` and `fork` keep a lower saved limit unless you set `--steps` explicitly. For older sessions, specify `--steps` or inspect the default with `--dry-run`.

For a small test in chat, select `/model openai gpt-6-luna`, then `/budget test` and `/effort low`. The test preset lowers each run to at most five model calls and 600 output tokens. For OpenAI it also caps input at 3,000 tokens. Tighter limits stay in place. Use `/budget` to inspect your limits and `/preview TASK` for an offline preview. Use `/cost` for session token counts. Your provider reports charges.

Use `/ask QUESTION` or `kiln ask "QUESTION"` for one answer without project files, tools or saved conversation history. For repository questions, use `/plan` before starting a task to allow only listing, searching and reading files.

## Web search

Use `/web --site docs.python.org What does islice do?` with a supported OpenAI or Anthropic model. Kiln sends your question and optional site filter without the repository, project instructions or chat history. Use public questions only. A lookup can incur search fees and input and output token charges.

```sh
kiln web --provider openai --model gpt-6-luna --site docs.python.org \
  --dry-run "What does islice do?"
```

Remove `--dry-run` to search. Kiln requests at most one native search per question. It checks cited HTTPS links against returned results, includes inline references and prints source URLs. A matching link does not verify the answer. Kiln withholds uncited answers and does not automatically retry.

Search results add input after token counting. Web search stays off under `--max-input` and the OpenAI `/budget test` preset. Use a separate `kiln web` command to leave the session budget intact.

## Reviewing a proposal

Review tracked files before connecting. Models can read eligible tracked text, including working changes. `--only PATH` limits edits. Sessions store snapshots and conversations locally. `--check 'command'` runs your check in a disposable macOS sandbox and requires a pass before applying. Shell tools are off by default.

For small local tasks with a required check, Kiln can compare a limited correction with the current solution or request drafts after an ineffective edit. These calls count toward `--steps`. A selection still requires a passing final check. Inspect `/diff` before `/apply` and use `/undo` to restore the recorded files.

## Automatic application

For a single task, specify the editable paths and required command before granting automatic application. In chat, set `/only PATH` and `/check COMMAND`, then `/auto on`. `/preview TASK` stays offline. Use `/auto off` to cancel. The grant ends when the session starts. Changing checkout, model, plan mode, private references, edit scope or check cancels it. It never carries to a resume or fork.

```sh
kiln run --auto --only lib/units.py --check 'python3 -m unittest' --dry-run "Fix the unit conversion"
```

Remove `--dry-run` to run the task. The final check must pass and the checkout, branch and commit must still match. Kiln uses the same checkout lock, snapshot validation and rollback record as manual application. Use `kiln undo ID` to revert. With `--project DIR`, use the same selector on undo. Only authorize trusted checks that test the requested behavior independently of the editable files. A passing command cannot establish requirements it does not check.

## Project instructions and context

All file paths are relative to the Git root. Kiln checks each directory from the root to your working folder, then loads additional rules when you target or access nested files. It uses the first eligible nonempty tracked file in each folder, in this order.

1. `AGENTS.override.md`
2. `AGENTS.md`
3. `CLAUDE.md`
4. `.claude/CLAUDE.md`
5. `.agent.md`

Use `/instructions` or `kiln instructions PATH` to see which sources apply. More specific rules apply to their subtree. Kiln keeps the original snapshot throughout the session. It skips `CLAUDE.local.md`. Untracked rules and symlinks are excluded by default. If an older snapshot contains `CLAUDE.local.md`, review it offline with `kiln diff ID` and start a new task before sending anything to a model.

Use `kiln memory` or `/memory` to inspect private reference names and sizes offline. `--agents` or `/agents on` includes eligible personal rules from `~/.agents/AGENTS.md`, enclosing development folders, and local AGENTS files. Enclosing links must point to the corresponding managed workspace file. `--memory` or `/memory on` includes matched project-index bullets from `~/.agents/memories` by path or origin. Registry entries, linked notes and source tags stay out. Ambiguous or conflicting matches can block sharing. Kiln does not write to shared memory.

These options send selected text to the chosen model, including a hosted API, and retain it in local session history. Review it first. The JSON replay omits private reference bodies and private checkpoints. Model output can still quote that content. Changing models, selecting a different checkout or forking clears private selections. Resume uses the original snapshot.

Use `/skills` to browse tracked project skills and personal skills in `.agents/skills`, `.claude/skills` and `.codex/skills`. Choose a skill in the picker or use `/skill NAME` before sending a task. The selected SKILL.md goes to the model. Starting a task with `$name` can select a tracked project skill only. Personal skills require explicit selection. Kiln does not run skill hooks. Use `/skill off` to clear the selection. A new chat, model switch or fork also clears it.

Use `/context` to see request size, active references, compaction history and cache counts when the provider reports them. Kiln limits long tool results and keeps the original records locally. `/compact` queues a local checkpoint for the next follow-up. Inspect it with `/preview TASK` or cancel with `/compact off`. The checkpoint keeps user requests, references, changed paths and the latest check. When space permits it also keeps the next line or byte for unfinished reads.

Kiln can shorten a new read, search, listing or diff to keep the previous messages intact. If a complete OpenAI read-only exchange with encrypted reasoning still exceeds the byte limit, Kiln can archive it as a unit and carry the visible observations forward as untrusted data. The original response remains in the local session. If an exchange cannot fit safely, increase `--context` on resume.

On supported OpenAI models, Kiln enables server compaction when the request window is at least 48,000 bytes and there is no input cap. Server compaction can add input tokens after OpenAI counts the request. With `--max-input` or `/budget test`, Kiln uses local checkpoints and still sends any existing encrypted compaction items needed to continue. A smaller request in bytes can still use many tokens. Token limits are per run. Check your provider for billed amounts.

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

Configure the client to start `kiln mcp` inside the Git checkout you want to share. The client handles the model and its own authentication. Kiln offers tools to read and prepare a proposal. You can limit writes with `--only` and provide a check with `--check` when launching the server. The client receives a proposal ID. Review it locally with `kiln diff ID`, then use `kiln apply ID` or `kiln undo ID`.

This tap distributes the executable and runtime notices. The source repository is private. Version 0.2 starts a separate session history and leaves 0.1 data alone.
