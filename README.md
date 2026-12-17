# dev-launcher

Fast, zero-dependency Python TUI project launcher for `~/dev` in WSL (or any Linux bash shell).

```text
╭ ◈ ~/dev · 10 folders · recent ──────────────────────────────────────────────────────────── ◢◢◢◢◤ ╮
│ / press / to filter...                    │  the-long-way-home-zxnext                  [ZX Next] │
│ ───────────────────────────────────────── │  ~/dev/the-long-way-home-zxnext                      │
│ ▸ 1 the-long-way-home-zxnext           ●  │  ─────────────────────────────────────────────────── │
│   2 midnight-hustle                    ✓  │  Branch  feature/v3-biome0-city-playtests  ↑3        │
│   3 tabdesk                            ✓  │  Status  ● 4 modified · 5 untracked                  │
│   4 anp2-zxnext-re                     ✓  │  Active  12 hours ago                                │
│   …                                       │                                                      │
│                                           │  Recent commits                                      │
│ ───────────────────────────────────────── │  • 78900a1 Merge pull request #124 …                 │
│   [+] Create new folder  (n)              │  ─────────────────────────────────────────────────── │
│   [~] Exit to ~/dev                       │  Enter shell  c claude  a agy  x codex  v code       │
╰ ↑↓/jk move · 1-9 jump · / filter · n new · s sort · Esc ~/dev ───────────────────────────────────╯
```

## Features

- **Instant startup**: ~2–3 ms first-frame render using Python stdlib (`termios`, `select`, TrueColor ANSI). Git metadata loads asynchronously in background threads so keypresses are never blocked.
- **Side-by-side live preview**: Git branch, ahead/behind counts, modified/untracked file counts, last activity, recent commits, and auto-detected stack tags (`ZX Next`, `.NET / C#`, `Node / Web`, `Python`, `Rust`, `Go`, `Docker`, etc.).
- **MRU sorting**: Remembers your most recently picked projects in `~/.cache/dev-launcher/mru.json` (`s` toggles `recent` ↔ `A–Z`).
- **New folder wizard (`n`)**: Inline modal to create a folder inside `~/dev` with optional `git init` and ZX Next `AGENTS.md` pointer.
- **Quick-launch hotkeys**: Jump into a project and launch the AI team lead `team-lead` (`t`), `claude-ds` (`d`, DeepSeek), `claude` (`c`), `agy` (`a`), `codex` (`x`), or VS Code `code .` (`v`) — automatically detected from `PATH`.
- **Smart WSL startup guard**: Auto-opens on fresh interactive WSL shells starting in `~`, `~/dev`, or `/mnt/*` (PowerShell/Windows paths), while staying out of the way in IDE terminals, `tmux`, subshells, and non-interactive commands.
- **Re-launch anytime**: Run `dev` or `d` from anywhere to switch projects.

## Install

```bash
git clone https://github.com/dadiggi/dev-launcher.git ~/dev/dev-launcher
cd ~/dev/dev-launcher
./install.sh
source ~/.bashrc
```

To remove it later:

```bash
./uninstall.sh
```

## Keybindings

| Key | Action |
|---|---|
| `↑` / `↓` or `j` / `k` | Move selection |
| `1` – `9` | Instant jump to project #1–#9 |
| `Enter` | `cd` into selected project (or activate `[+]` / `[~]`) |
| `/` | Fuzzy-filter projects (`Esc` clears) |
| `n` | Open **Create new folder** modal |
| `s` | Toggle sort order (`recent` ↔ `A–Z`) |
| `c` / `a` / `x` / `v` | `cd` into project and run `claude` / `agy` / `codex` / `code .` |
| `Esc` / `q` | Exit into `~/dev` (on WSL startup) or cancel (when run via `dev`/`d`) |

## Configuration

| Environment Variable | Default | Purpose |
|---|---|---|
| `DEV_LAUNCHER_DIR` | `~/dev` | Target projects directory |
| `DEV_LAUNCHER_ZXNEXT_RULES` | `~/.ai/zxnext/rules.md` | Rules path written when ZX Next checkbox is enabled |
| `NO_DEV_LAUNCHER` | *(unset)* | Set to `1` to disable auto-launch on shell startup |
