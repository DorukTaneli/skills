---
name: council-consensus
description: Run a short three-model discussion in T3 Code when the user asks the council to debate a question or reach a shared decision.
---

# Council Consensus

## Round 1 — Independent Opinions

Use `delegate_task` to ask all three models in parallel for independent, read-only opinions. Give each the same neutral question and context without revealing anyone's position.

- `antigravity` → `gemini-4-neon` (`thought_level: "medium"`)
- `claudeAgent` → `claude-opus-5-6` (`effort: "medium"`)
- `codex` → `gpt-6.3-astra` (`reasoningEffort: "medium"`)

## Round 2 — Discussion

Once all three finish, use `t3_thread_send` to share all three replies verbatim with each existing thread. Ask each model to respond to the others' arguments and say what it prefers, accepts or opposes and why.

Use `t3_thread_wait` to collect all replies. If all three accept an option, go straight to the summary. If several qualify, favor the one with the most first choices.

## Round 3 — Final Resolution (if needed)

If there's no consensus, share the latest replies with all three models and collect their final positions. Stop here even if they still disagree.

## Summary

Summarize the decision, who changed their mind and why, and any remaining objections. If there's no consensus, recommend the strongest option and explain why. Include model names and thread links.
