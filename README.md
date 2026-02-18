# agent_toolkit

A small helper toolkit for Codex CLI.

## Tool 1: `codex_exec`
`codex_exec` wraps `codex exec` with a default system prompt and passes your instruction as the user message.

## Install
```bash
./install.sh
```

This installs `codex_exec` to `~/.local/bin/codex_exec`.

## Usage
```bash
codex_exec "Create a short changelog from recent commits"
```

Or with stdin:
```bash
echo "Explain what this folder does" | codex_exec
```
