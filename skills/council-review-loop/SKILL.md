---
name: council-review-loop
description: Orchestrates a bounded 3-model code review loop in T3 Code using read-only Gemini 4 Neon, Claude Opus 5.5, and Codex GPT-6.3 Astra reviewers in parallel. Use when the user asks for a review loop, multi-model code review, or cross-model audit of changes.
---

# Council Review Loop

Run 3 independent read-only reviewers in parallel, fix valid blockers locally (unless review/audit only), and run at most one scoped re-check. Prioritize simplicity — never overengineer or expand scope.

## 1. Round 1 — Blind Parallel Review

Pin the scope first: base ref/SHA (or working tree diff), explicit untracked files, 2-sentence task intent, key `AGENTS.md` guardrails, and a pre-dispatch `git status --porcelain` + `git diff HEAD` snapshot. Keep secrets and private files (`.env`, credentials) out of the brief.

Dispatch 3 parallel `delegate_task` reviews (`mode: "async"`, `role: "review"`, `isolation: "shared"`):
- `antigravity` → `gemini-4-neon` (`thought_level: "high"`)
- `claudeAgent` → `claude-opus-5-5` (`effort: "high"`; `"xhigh"` only if requested or high-risk like auth/migrations)
- `codex` → `gpt-6.3-astra` (`reasoningEffort: "high"`; `"xhigh"` only if requested or high-risk)

If `delegate_task` is unavailable or all 3 fail, stop and tell the user; if 1–2 fail, continue with the rest and note which were skipped.

Give all 3 the exact same brief:
- **Strictly read-only:** No file edits, no printing secrets, and no running builds, tests, or dev servers.
- **Evidence-gated (max 5 findings):** Real bugs, regressions, edge cases, and security/privacy issues only. Every finding needs `file:line`, severity (`Critical` / `Medium` / `Minor`), and a **concrete failure scenario** — omit anything without one.
- **Simplicity:** Do not suggest overengineering, speculative abstractions, or scope creep.

## 2. Triage, Fix & Verify

Once all active reviewers finish:
1. Compare `git status --porcelain` and `git diff HEAD` against the pre-dispatch snapshot; flag any unexpected working-tree changes to the user (never auto-revert).
2. Deduplicate findings and drop any lacking a concrete failure scenario.
3. If the user asked for a review/audit only (or the target isn't the current working tree), report the triaged findings and stop.
4. Otherwise, fix valid `Critical` / `Medium` issues directly, skip `Minor` nits and overengineering with a 1-line reason, and run repo verification (`typecheck`, `test`, respecting repo rules).

## 3. Round 2 — Scoped Re-Check (Max 2 Rounds Total)

- Stop after Round 1 if zero `Critical` / `Medium` findings were fixed or credibly disputed.
- Otherwise, take a fresh `git status --porcelain` + `git diff HEAD` snapshot and send fresh `delegate_task` re-checks **only** to reviewers whose `Critical` / `Medium` finding was fixed or disputed, reusing their Round 1 model/options, scope, `AGENTS.md` guardrails, and strictly read-only rules. Include the original finding(s), fix diff, verification output, and 1-line rebuttals. **Forbid new findings on untouched code.**
- Hard stop after Round 2. Report what was fixed, skipped (with reasons), and verified, and escalate any remaining `Critical` / `Medium` issue (unresolved dispute, failed fix, or new bug introduced by a fix) to the user with a concise summary.
