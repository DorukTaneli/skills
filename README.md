# Skills

Personal global AI agent skills synced across machines (Antigravity, Claude Code, and Codex).

## Setup

Clone once per machine and run the link script for your OS:

**macOS / Linux:**
```bash
git clone git@github.com:DorukTaneli/skills.git ~/projects/skills
cd ~/projects/skills && ./link.sh
```

**Windows (PowerShell):**
```powershell
git clone git@github.com:DorukTaneli/skills.git "$HOME\projects\skills"
cd "$HOME\projects\skills"; powershell -ExecutionPolicy Bypass -File .\link.ps1
```

This symlinks (or junctions on Windows) every `skills/<name>/` folder into:
- `~/.gemini/config/skills/` (Antigravity)
- `~/.claude/skills/` (Claude Code)
- `~/.codex/skills/` (Codex)

## Updating & Adding Skills

- **Sync edits:** `git pull` updates all linked agents automatically.
- **Add a new skill:** Create `skills/<name>/SKILL.md`, commit/push, and re-run `./link.sh` or `.\link.ps1` once on each machine.

## Included Skills

- **`council-review-loop`** — Bounded 2-round, read-only 3-model code review loop in T3 Code (Gemini 4 Neon, Claude Opus 5.5, Codex GPT-6.3 Astra).
- **`council-opinion`** — Gemini 4 Neon, Claude Opus 5.5, and GPT-6.3 Astra give independent opinions at medium effort, followed by a brief synthesis and recommendation.
