---
name: council
description: Get independent opinions and optional discussion from three models in T3 Code when the user asks the council.
---

# Council

## Round 1 — Opinions

Use `delegate_task` to ask all three models in parallel for independent, read-only opinions. Give each the same neutral question and context without revealing anyone's position.

- `antigravity` → `gemini-4-neon` (`thought_level: "medium"`)
- `claudeAgent` → `claude-opus-5-6` (`effort: "medium"`)
- `codex` → `gpt-6.3-astra` (`reasoningEffort: "medium"`)

Continue to Round 2 only if their differences could materially affect the decision.

## Round 2 — Discussion

Use `t3_thread_send` in parallel to share all three replies verbatim with each existing thread. Ask each model to respond to the others' arguments and state which options it prefers or accepts.

## Round 3 — Resolution

If there's no consensus, repeat Round 2 once with the latest replies.

## Summary

Summarize the results, include thread links.
