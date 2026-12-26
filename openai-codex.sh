# OpenAI Codex CLI (codex) shell shortcuts (zsh / bash). Source this file from ~/.zshrc or ~/.bashrc.

# ------------------------------------------------------------------------------
# Codex — Base Variables (set before sourcing to override)
# ------------------------------------------------------------------------------
if [ -z "${CDX_BIN:-}" ]; then
  if [ -x "$HOME/.local/bin/codex" ]; then
    CDX_BIN="$HOME/.local/bin/codex"
  else
    CDX_BIN="codex"   # fall back to whatever is on PATH
  fi
fi
CDX_MINI_MODEL="${CDX_MINI_MODEL:-gpt-6-luna}"   # fast, affordable model used by cdx-mini

# Aliases below are single-quoted so the variables expand when the alias runs.
# That keeps argument boundaries intact, including paths that contain spaces.
# Nothing here redefines `codex` itself, so scripts and `codex <subcommand>` keep working.
# There is no shortcut for --yolo on purpose. Type it out: codex --yolo

# ------------------------------------------------------------------------------
# Core Shortcuts (Consistent Naming Matrix)
#   r = resume --last (most recent session here)   f = fork
#   y = --approve-for-me (automatic review, workspace-write sandbox)
#   a = -a never -s workspace-write (never asks, writes limited to the workspace)
#   c after y / a = continue the most recent session
#   w = --worktree    d = --add-dir    c alone = -C <dir>
# ------------------------------------------------------------------------------
alias cdx='"$CDX_BIN"'   # fresh session, optionally with a prompt
alias cdxr='"$CDX_BIN" resume --last'   # continue the most recent session
alias cdx-resume='"$CDX_BIN" resume'   # session picker, or resume by id / name
alias cdxf='"$CDX_BIN" fork'   # fork a session from the picker, or by id
alias cdxfl='"$CDX_BIN" fork --last'   # fork the most recent session

# Approvals reviewed automatically
alias cdxy='"$CDX_BIN" --approve-for-me'   # automatic approval review, fresh
alias cdxyc='"$CDX_BIN" resume --last --approve-for-me'   # automatic approval review, continue
alias cdxyw='"$CDX_BIN" --approve-for-me --worktree'   # automatic approval review, new worktree

# Never asks, sandboxed to the workspace
alias cdxa='"$CDX_BIN" -a never -s workspace-write'   # no approval pauses, fresh
alias cdxac='"$CDX_BIN" resume --last -a never -s workspace-write'   # no approval pauses, continue

# ------------------------------------------------------------------------------
# Model, Effort & Search
# ------------------------------------------------------------------------------
alias cdx-max='"$CDX_BIN" -c model_reasoning_effort=max'   # max reasoning effort
alias cdx-cheap='"$CDX_BIN" -c model_reasoning_effort=low'   # low reasoning effort
alias cdx-mini='"$CDX_BIN" -m "$CDX_MINI_MODEL"'   # fast, affordable model
alias cdx-search='"$CDX_BIN" --search'   # live web search
alias cdx-local='"$CDX_BIN" --oss --local-provider ollama'   # local open-source model via Ollama
alias cdx-profile='"$CDX_BIN" -p'   # layer a named profile on your config

# ------------------------------------------------------------------------------
# Isolation & Scope
# ------------------------------------------------------------------------------
alias cdxw='"$CDX_BIN" --worktree'   # new managed git worktree
alias cdx-ro='"$CDX_BIN" -s read-only'   # read-only sandbox
alias cdxd='"$CDX_BIN" --add-dir'   # one extra writable directory
alias cdxc='"$CDX_BIN" -C'   # run against another directory

# ------------------------------------------------------------------------------
# Cloud & Remote
# ------------------------------------------------------------------------------
alias cdx-cloud='"$CDX_BIN" --cloud'   # open the session on Codex Cloud
alias cdx-remote='"$CDX_BIN" remote-control'   # remote-control daemon: start | stop | pair

# ------------------------------------------------------------------------------
# Review
# ------------------------------------------------------------------------------
alias cdx-review-wip='"$CDX_BIN" review --uncommitted'   # review staged, unstaged and untracked changes
alias cdx-review-commit='"$CDX_BIN" review --commit'   # review one commit by SHA

# ------------------------------------------------------------------------------
# Subcommand & Inspection Helpers
# ------------------------------------------------------------------------------
alias cdx-agents='"$CDX_BIN" agents'   # browse and switch sessions
alias cdx-archive='"$CDX_BIN" archive'   # archive a session by id or name
alias cdx-mcp='"$CDX_BIN" mcp list'   # list configured MCP servers
alias cdx-features='"$CDX_BIN" features list'   # list feature flags
alias cdx-models='"$CDX_BIN" debug models'   # print the model catalog as JSON
alias cdx-fix='"$CDX_BIN" doctor'   # check install, config, auth and runtime health
alias cdx-login='"$CDX_BIN" login'   # authenticate
alias cdx-update='"$CDX_BIN" update'   # update the CLI

# ------------------------------------------------------------------------------
# Smart Functions (Handle edge cases aliases cannot)
# ------------------------------------------------------------------------------
# Drop same-named aliases from other alias files, or the definitions below fail to parse.
unalias cdxp cdxj cdxx cdxq cdxqd cdx-review 2>/dev/null

# The headless functions set approval_policy with -c, because `codex exec` has no -a flag and
# silently ignores one placed before it.

# Headless, read-only, prints the answer: cat error.log | cdxp "Summarize these errors"
cdxp() {
  "$CDX_BIN" exec -c approval_policy=never -s read-only "$@"
}

# The same, as JSONL events for jq or CI
cdxj() {
  "$CDX_BIN" exec -c approval_policy=never --json -s read-only "$@"
}

# Headless run that may edit the workspace; also saves the final message to a file
cdxx() {
  "$CDX_BIN" exec -c approval_policy=never -s workspace-write -o ./codex-last-message.md "$@"
}

# Quick one-shot question: low effort, read-only, no saved session, works outside git.
# All arguments are joined into the prompt, so quotes are optional.
cdxq() {
  "$CDX_BIN" exec -c approval_policy=never --effort low -s read-only --ephemeral --skip-git-repo-check "$*"
}

# Deep one-shot question: xhigh effort, still read-only
cdxqd() {
  "$CDX_BIN" exec -c approval_policy=never --effort xhigh -s read-only --ephemeral --skip-git-repo-check "$*"
}

# Review the current branch against a base branch (default: main)
cdx-review() {
  "$CDX_BIN" review --base "${1:-main}"
}
