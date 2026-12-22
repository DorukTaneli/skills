---
name: council-review-loop
description: Run a bounded 3-model code review loop in T3 Code using read-only Gemini 4 Neon, Claude Opus 5.6, and Codex GPT-6.3 Astra reviewers in parallel. Use when the user asks for council-review-loop.
---

# Council Review Loop

Use `delegate_task` (`role: "review"`) to run 3 independent read-only reviewers in parallel:

- `antigravity` → `gemini-4-neon` (`thought_level: "high"`)
- `claudeAgent` → `claude-opus-5-6` (`effort: "high"`)
- `codex` → `gpt-6.3-astra` (`reasoningEffort: "high"`)

Use `"xhigh"` on Claude/Codex for high-risk changes.

Give all 3 the exact same brief with pinned scope (base ref or working tree diff, untracked files, brief intent, key `AGENTS.md` guardrails):
- **Strictly read-only:** no file edits, printing secrets, builds, tests, or dev servers.
- **Max 5 evidence-gated findings:** real bugs, regressions, edge cases, or security issues only — each needs `file:line`, severity (`Critical` / `Medium` / `Minor`), and a concrete failure scenario.
- **Simplicity:** no overengineering or scope creep.

Once all reviewers finish, fix the issues you agree with locally (`Critical` / `Medium`, or `Minor` when multiple reviewers flag it) and run repo verification.
Drop unsupported findings, skip remaining `Minor` nits and overengineering.

If any `Critical` / `Medium` finding was fixed or disputed, run one fresh `delegate_task` re-check **only** with those reviewers (same options, scope, and read-only rules), sharing the original finding, fix diff, verification output, and brief rebuttals — forbid new findings on untouched code. Hard stop after this re-check.

Summarize fixes, skips, verification, and any unresolved blockers with model names and thread links.
