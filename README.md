# Skills

Shared skills and global instructions for Codex, Claude Code, and Antigravity.

Edit [AGENTS.md](AGENTS.md) for rules that apply everywhere. Keep project-specific instructions in each project's repo.

| Agent | Global instructions | Skills |
| --- | --- | --- |
| Codex | `~/.codex/AGENTS.md` | `~/.codex/skills/` |
| Claude Code | `~/.claude/CLAUDE.md` | `~/.claude/skills/` |
| Antigravity | `~/.gemini/AGENTS.md` | `~/.gemini/config/skills/` |

## Setup

Clone once per machine and run the link script for your OS.

**macOS / Linux**
```bash
git clone git@github.com:DorukTaneli/skills.git ~/projects/skills
cd ~/projects/skills && ./link.sh
```

**Windows (PowerShell)**
```powershell
git clone git@github.com:DorukTaneli/skills.git "$HOME\projects\skills"
cd "$HOME\projects\skills"; powershell -ExecutionPolicy Bypass -File .\link.ps1
```

The scripts link `AGENTS.md` and each `skills/<name>/` folder. They skip existing instruction files and unrelated instruction links. Review any skipped files, move them aside, then rerun the script. Leave `~/.gemini/GEMINI.md` separate to avoid loading the same rules twice.

Windows uses junctions for skills. If file symlinks fail, enable Developer Mode or rerun PowerShell as administrator.

## Updates

- Run `git pull` to sync edits to linked files.
- After adding a new `skills/<name>/SKILL.md`, rerun the link script on each machine.

## Included Skills

- **`council-review-loop`** — Bounded 2-round, read-only 3-model code review loop in T3 Code (Gemini 4 Neon, Claude Opus 5.5, Codex GPT-6.3 Astra).
- **`council-opinion`** — Gemini 4 Neon, Claude Opus 5.5, and GPT-6.3 Astra give independent opinions at medium effort, followed by a brief synthesis and recommendation.
