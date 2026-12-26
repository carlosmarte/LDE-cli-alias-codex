# LDE-cli-alias-codex

Shell aliases around the OpenAI Codex CLI (`codex`) so common launch modes are a few keystrokes:
continue, fork, automatic approval review, worktrees, effort, headless runs, and code review.
Everything lives in a single file, [`openai-codex.sh`](openai-codex.sh), and works in zsh and bash.

This is the `codex` counterpart of
[LDE-cli-alias-antigravity](https://github.com/carlosmarte/LDE-cli-alias-antigravity),
[LDE-cli-alias-claude](https://github.com/carlosmarte/LDE-cli-alias-claude) and
[LDE-cli-alias-github-copilot](https://github.com/carlosmarte/LDE-cli-alias-github-copilot). The
shortcut names come from the
[OpenAI Codex CLI Aliases Guide](https://github.com/carlosmarte/LDE-agent-harness-cli-aliases/blob/main/openai-codex-cli-aliases.md).
Flags were checked against Codex CLI 0.180.0.

## Prerequisites

Install the CLI with `npm install -g @openai/codex` or `brew install --cask codex`, then run
`codex login` once.

## Naming matrix

Shortcuts start with `cdx`. Short suffixes are for daily launch modes, and `cdx-<word>` is for the
rest. Nothing redefines `codex` itself, so scripts and `codex <subcommand>` keep working.

| Suffix | Flag |
|---|---|
| `r` | `resume --last` (most recent session) |
| `f` | `fork` (picker, or session id) |
| `y` | `--approve-for-me` (approvals reviewed automatically, `workspace-write` sandbox) |
| `a` | `-a never -s workspace-write` (never asks, writes limited to the workspace) |
| `yc` / `ac` | The same, continuing the most recent session |
| `w` | `--worktree` |
| `d` | `--add-dir` |
| `c` | `-C <dir>` |
| `p` / `j` / `x` | Headless `codex exec`: text / JSONL / may edit files |

## Permissions

Codex combines an approval policy (`-a`) with a sandbox (`-s`).

| Shortcuts | Approvals | Sandbox |
|---|---|---|
| `cdx`, `cdxr` and most others | Your config | Your config |
| `cdxy`, `cdxyc`, `cdxyw` | Reviewed automatically | `workspace-write` |
| `cdxa`, `cdxac` | Never asks, blocked actions fail | `workspace-write` |
| `cdx-ro` | Your config | `read-only` |
| `cdxp`, `cdxj`, `cdxq`, `cdxqd` | Never asks, blocked actions fail | `read-only` |
| `cdxx` | Never asks, blocked actions fail | `workspace-write` |

> [!NOTE]
> No shortcut uses `--yolo` (`--dangerously-bypass-approvals-and-sandbox`), which removes both
> approvals and the sandbox. If you need it in a disposable environment, type it out.

## Differences from the `agy`, `claude` and `copilot` shortcuts

- **`cdxc` is not continue.** It runs Codex against another directory. Continue is `cdxr`.
- **`cdxy` is not full bypass.** Requests go through automatic review, inside the sandbox.
- **There is no plan-mode flag.** `cdx-ro` is the closest: Codex can explore but not write.

| Workflow | Claude | Antigravity | Copilot | Codex |
|---|---|---|---|---|
| Fresh session | `cl` | `ag` | `cop` | `cdx` |
| Continue latest | `clc` | `agc` | `copc` | `cdxr` |
| Resume picker | `clr` | `agrf` | `copr` | `cdx-resume` |
| Seed interactive prompt | `cl "prompt"` | `agi "prompt"` | `copi "prompt"` | `cdx "prompt"` |
| Fewer prompts | `cle` | `aga` | `copy` | `cdxy` / `cdxa` |
| Worktree | `clw` | none | `copw` | `cdxw` |
| Fast one-shot | `clq "prompt"` | `agq prompt` | `copq prompt` | `cdxq prompt` |
| Code review | `clrev` | none | `cop-review` | `cdx-review` |

## Aliases

`codex` below stands for `$CDX_BIN`.

| Alias | Runs | What it does |
|---|---|---|
| `cdx` | `codex` | Fresh session, optionally with a prompt. |
| `cdxr` | `codex resume --last` | Continue the most recent session. |
| `cdx-resume` | `codex resume` | Session picker, or resume by id / name. |
| `cdxf` | `codex fork` | Fork a session from the picker, or by id. |
| `cdxfl` | `codex fork --last` | Fork the most recent session. |
| `cdxy` | `codex --approve-for-me` | Automatic approval review, fresh. |
| `cdxyc` | `codex resume --last --approve-for-me` | Automatic approval review, continue. |
| `cdxyw` | `codex --approve-for-me --worktree` | Automatic approval review, new worktree. |
| `cdxa` | `codex -a never -s workspace-write` | No approval pauses, fresh. |
| `cdxac` | `codex resume --last -a never -s workspace-write` | No approval pauses, continue. |
| `cdx-max` | `codex -c model_reasoning_effort=max` | Max reasoning effort. |
| `cdx-cheap` | `codex -c model_reasoning_effort=low` | Low reasoning effort. |
| `cdx-mini` | `codex -m $CDX_MINI_MODEL` | Fast, affordable model. |
| `cdx-search` | `codex --search` | Live web search. |
| `cdx-local` | `codex --oss --local-provider ollama` | Local open-source model via Ollama. |
| `cdx-profile` | `codex -p` | Layer a named profile on your config. |
| `cdxw` | `codex --worktree` | New managed git worktree. |
| `cdx-ro` | `codex -s read-only` | Read-only sandbox. |
| `cdxd` | `codex --add-dir` | One extra writable directory. |
| `cdxc` | `codex -C` | Run against another directory. |
| `cdx-cloud` | `codex --cloud` | Open the session on Codex Cloud. |
| `cdx-remote` | `codex remote-control` | Remote-control daemon: start \| stop \| pair. |
| `cdx-review-wip` | `codex review --uncommitted` | Review staged, unstaged and untracked changes. |
| `cdx-review-commit` | `codex review --commit` | Review one commit by SHA. |
| `cdx-agents` | `codex agents` | Browse and switch sessions. |
| `cdx-archive` | `codex archive` | Archive a session by id or name. |
| `cdx-mcp` | `codex mcp list` | List configured MCP servers. |
| `cdx-features` | `codex features list` | List feature flags. |
| `cdx-models` | `codex debug models` | Print the model catalog as JSON. |
| `cdx-fix` | `codex doctor` | Check install, config, auth and runtime health. |
| `cdx-login` | `codex login` | Authenticate. |
| `cdx-update` | `codex update` | Update the CLI. |

Interactive effort and headless approvals use `-c` because Codex has no dedicated flag for them there.
Codex marks `-c` as deprecated, so a later release may need a change here. For a permanent effort, set `model_reasoning_effort` in `~/.codex/config.toml` or a profile.

## Functions

| Function | What it does |
|---|---|
| `cdxp "prompt"` | Headless answer in the read-only sandbox. Piped stdin is added to the prompt. |
| `cdxj "prompt"` | The same, printed as JSONL events. |
| `cdxx "prompt"` | Headless run that may edit the workspace. Saves the final message to `./codex-last-message.md`. |
| `cdxq question` | Quick one-shot answer at `low` effort. Read-only, no saved session, works outside git. |
| `cdxqd question` | The same at `xhigh` effort. |
| `cdx-review [base]` | Reviews the current branch against `base` (default `main`). |

`cdxq` and `cdxqd` join all their arguments into one prompt, so quotes are optional. `cdxp`, `cdxj`
and `cdxx` take one quoted prompt plus any extra `codex exec` flags, and need a git repository unless
you add `--skip-git-repo-check`.

`cdxx` overwrites `codex-last-message.md` on each run. Add it to `.gitignore` if you use it often.

## Changes from the guide

- `cdxp`, `cdxj` and `cdxx` use `-c approval_policy=never`. `codex exec -a never` is an error, and
  `codex -a never exec` runs but silently keeps `on-request` approvals.
- `cdx-apply` is gone, because `codex apply` no longer exists.
- `cdx-max` uses `max` effort. The guide used `high`, which is no longer the top level.
- `cdx-mini` uses `gpt-6-luna`. `gpt-5-mini` is no longer in the model catalog.
- `cdx-review` is a function, so the base branch can be changed.
- Profiles are now separate files, `~/.codex/<name>.config.toml`: `cdx-profile deep`.

## Configuration

Set a variable before the file is sourced to override it.

| Variable | Default | Purpose |
|---|---|---|
| `CDX_BIN` | `$HOME/.local/bin/codex` if it exists, otherwise `codex` from `PATH` | The Codex CLI executable. |
| `CDX_MINI_MODEL` | `gpt-6-luna` | The model used by `cdx-mini`. `cdx-models` lists what your account offers. |

Paths containing spaces are supported.

## Install

The aliases are sourced from `~/.zshrc`. The recommended location for the file is
`/Users/Shared/LDE/cli-aliases/openai-codex.sh` so it is shared across users on the machine.
The loader below reads only that folder; to keep the file elsewhere, source it directly.

```sh
mkdir -p /Users/Shared/LDE/cli-aliases
curl -fsSL https://raw.githubusercontent.com/carlosmarte/LDE-cli-alias-codex/main/openai-codex.sh \
  -o /Users/Shared/LDE/cli-aliases/openai-codex.sh

# add the shared loader to ~/.zshrc, unless it is already there
grep -qF '>>> LDE cli-aliases loader >>>' ~/.zshrc || cat >> ~/.zshrc <<'ZSH'

# >>> LDE cli-aliases loader >>>
# Sources every LDE-cli-alias-* file; (N) = no error when the folder is empty or missing
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh(N); do
  source "$_lde_alias_file"
done
unset _lde_alias_file
# <<< LDE cli-aliases loader <<<
ZSH

source ~/.zshrc
```

Or, if you have this repo cloned, source it straight from the checkout:

```sh
echo 'source /path/to/LDE-cli-alias-codex/openai-codex.sh' >> ~/.zshrc
```

### The `~/.zshrc` loader

One loader block in `~/.zshrc` serves every `LDE-cli-alias-*` repo. It sources each `*.sh` file in
`/Users/Shared/LDE/cli-aliases/`, so adding another alias file needs no further `~/.zshrc` edit:

```zsh
# >>> LDE cli-aliases loader >>>
# Sources every LDE-cli-alias-* file; (N) = no error when the folder is empty or missing
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh(N); do
  source "$_lde_alias_file"
done
unset _lde_alias_file
# <<< LDE cli-aliases loader <<<
```

> [!WARNING]
> - **Add it once.** The block is shared by all `LDE-cli-alias-*` repos. Do not add one per repo.
> - **Remove older single-file lines.** If `~/.zshrc` still has a line such as
>   `[ -f /Users/Shared/LDE/cli-aliases/openai-codex.sh ] && source ...`, delete it, or the file loads twice.
> - **Every `*.sh` file in the folder runs in every new terminal.** Keep only files you trust there,
>   and do not make the folder writable by other users. Other file types are ignored.
> - **Name clashes: the last file wins.** Files load in alphabetical order, so if two define the
>   same name, the later filename takes effect.
> - **Keep the files fast.** A command that runs while a file loads, such as `$(brew --prefix)` or
>   `eval "$(tool init)"`, slows down every new terminal. Put it inside a function instead.
> - **zsh only.** `(N)` is a syntax error in bash. In `~/.bashrc`, use the version below.

```bash
for _lde_alias_file in /Users/Shared/LDE/cli-aliases/*.sh; do
  if [ -f "$_lde_alias_file" ]; then source "$_lde_alias_file"; fi
done
unset _lde_alias_file
```

### Installing with an AI agent

[`AGENTS.md`](AGENTS.md) contains step-by-step instructions for a coding agent (Claude Code,
Codex, Cursor, etc.) to install `openai-codex.sh` into your `~/.zshrc`. The agent defaults to the shared
path above and asks for confirmation before downloading or editing anything.

## Update

Re-run the `curl` command above to overwrite the file with the latest version, then
`source ~/.zshrc` or open a new shell.

## Uninstall

Delete the file. Leave the loader in `~/.zshrc`, because other `LDE-cli-alias-*` files use it:

```sh
rm /Users/Shared/LDE/cli-aliases/openai-codex.sh
```

## Verify

```sh
alias | grep -E '^(alias )?cdx'
cdx --version
alias cdxy         # shows the approval flag
cdxq say ok        # sends a real prompt and uses your quota
```

## License

[MIT](LICENSE)
