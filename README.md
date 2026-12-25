# Devconfig

Version-controlled configuration for Herdr, OpenCode, and Codex on macOS and
WSL. Only static configuration is tracked; credentials, caches, databases,
logs, sessions, and other runtime state are excluded.

## Configuration mapping

| Application | Repository path | Installed path (macOS and WSL) |
|---|---|---|
| Herdr | `herdr/config.toml` | `~/.config/herdr/config.toml` |
| OpenCode | `opencode/opencode.jsonc` | `~/.config/opencode/opencode.jsonc` |
| OpenCode DCP config | `opencode/dcp.jsonc` | `~/.config/opencode/dcp.jsonc` |
| OpenCode agents | `opencode/agents/` | `~/.config/opencode/agents/` |
| OpenCode commands | `opencode/commands/` | `~/.config/opencode/commands/` |
| OpenCode skills | `opencode/skills/` | `~/.config/opencode/skills/` |
| OpenCode plugins | `opencode/plugins/` | `~/.config/opencode/plugins/` |
| Codex | `codex/config.toml` | `~/.codex/config.toml` |

The OpenCode file was sourced from `~/.config/opencode/opencode.json` and is
tracked as `opencode/opencode.jsonc`.

## Install

Run the script for the current machine from the repository root:

```bash
# macOS
./scripts/install-mac.sh

# WSL
./scripts/install-wsl.sh
```

The scripts are executable and locate the repository root automatically, so
they can also be invoked by path from any directory. Both scripts install the
Herdr, OpenCode, and Codex configuration into their standard per-user paths.

Each script:

- creates the destination directories;
- backs up existing files that would be overwritten under
  `~/.config/devconfig-backups/<timestamp>/`, preserving their `$HOME`-relative
  paths;
- backs up and removes a legacy `~/.config/opencode/opencode.json` so only the
  managed `opencode.jsonc` is active;
- copies only the files listed in the mapping above, skipping `.gitkeep`;
- leaves unrelated local files alone and never copies credentials or runtime
  state.

## Agent prompt

Give this prompt to an agent working in this repository:

> Read `README.md`, then install the managed Herdr, OpenCode, and Codex
> configuration for this machine. Detect whether the machine is macOS or WSL
> and run the matching executable install script from the repository root:
> `./scripts/install-mac.sh` on macOS or `./scripts/install-wsl.sh` on WSL.
> Verify the installed files against the configuration mapping, report any
> backup path created under `~/.config/devconfig-backups/`, and do not copy or
> overwrite credentials, logs, caches, sessions, databases, or other runtime
> state.

## Excluded runtime files

These are intentionally not tracked or installed:

- **All applications:** credentials, tokens, logs, sockets, locks, caches,
  sessions/history, databases, and installed binaries.
- **Herdr:** `.plugins.lock`, `herdr-client.log`, `herdr-server.log`, `*.sock`,
  `session.json`, and `session-snapshots/`.
- **OpenCode:** `service.json` (runtime service registration) and runtime state
  under `~/.local/share/opencode` and `~/.local/state/opencode`.
- **Codex:** `auth.json`, `auth.json.lock`, `auth.lock`, `*.sqlite*`,
  `history.jsonl`, `session_index.jsonl`, `models_cache.json`,
  `installation_id`, `version.json`, `slash_command_usage.json`, and the
  `log/`, `sessions/`, `shell_snapshots/`, `cache/`, `packages/`, `plugins/`,
  `.tmp/`, and `tmp/` directories.
