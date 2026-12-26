<img src="assets/icon.svg" width="64" height="64" alt="">

# RAD-stack

My rules and skills for Claude Code, Codex and Antigravity. They work inside and outside [T3 Code](https://t3.codes).

## Set up a machine

```sh
git clone https://github.com/Rahul-Anil/rad-stack ~/rad-stack
cd ~/rad-stack
./install.sh --dry-run   # show the changes
./install.sh
```

Sign in to each agent and to `gh` first. pstack in Antigravity also needs Node 20 or later.
Keep the folder in the same place, because the agents link to it.

- **Update:** `git pull && ./install.sh`
- **Check:** `./install.sh --check`

## What is in it

| Path | Purpose |
|---|---|
| `AGENTS.md` | Rules for every agent |
| `claude/CLAUDE.md` | Imports `AGENTS.md` and adds Claude-only rules |
| `skills/` | My skills, and a copy of `asd-ste100` |
| `vendor/tstack/` | Theo's skills, not changed |
| `pstack/` | pstack model choices, with automatic routing off |
| `install.sh` | Links everything and installs [pstack](https://github.com/michael-denyer/pstack-claude) |

Do not commit secrets or work details to this repo.
