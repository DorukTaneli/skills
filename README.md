# Skills

Shared skills and a global `AGENTS.md` for Codex, Claude Code, and Antigravity.

Edit [global-agents.md](global-agents.md) for rules that apply everywhere. Keep project-specific instructions in each project's repo.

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

**Windows**

Use PowerShell 7 (`pwsh`) with Developer Mode enabled. For Windows PowerShell 5.1, run as administrator and replace `pwsh` with `powershell`.
```powershell
git clone git@github.com:DorukTaneli/skills.git "$HOME\projects\skills"
cd "$HOME\projects\skills"
pwsh -ExecutionPolicy Bypass -File .\link.ps1
```

The scripts link `global-agents.md` and each `skills/<name>/` folder (junctions on Windows). They skip existing instruction files and unrelated instruction links. Review any skipped files, move them aside, then rerun the script. Leave `~/.gemini/GEMINI.md` separate to avoid loading the same rules twice.

If you linked this repo’s old `AGENTS.md`, remove only the links pointing to it and rerun the script.

### Skills only (`npx`)

If you prefer not to clone the repo (and don't need `global-agents.md`), you can install the skills directly with the Skills CLI:

```bash
npx skills add DorukTaneli/skills
```

Pass `-g` to install globally, or `--skill <name>` to install a single skill.

## Updates

- Run `git pull` to sync edits to linked files.
- After adding a new `skills/<name>/SKILL.md`, rerun the link script on each machine.

## Included Skills

- **`council-review-loop`** — Bounded 2-round, read-only 3-model code review loop in T3 Code (Gemini 4 Neon, Claude Opus 5.5, Codex GPT-6.3 Astra).
- **`council-opinion`** — Gemini 4 Neon, Claude Opus 5.5, and GPT-6.3 Astra give independent opinions at medium effort, followed by a brief synthesis and recommendation.
