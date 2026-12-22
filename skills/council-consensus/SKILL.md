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

Once all three finish, use `t3_thread_send` in parallel to share all three replies verbatim with each existing thread.

Ask each model to address the others' arguments, name its first choice, and say whether it accepts or opposes each option and why. They may propose a better option. Tell them to change positions only when convinced by an argument, never just to reach agreement.

## Round 3 — Final Resolution (if needed)

If no option is accepted by all three, share the latest replies in parallel and ask each model for its final first choice and whether it accepts each remaining option. Stop here even if they still disagree.

## Summary

If several options have unanimous acceptance, favor the one with the most first choices. Break ties on the merits.

Summarize the decision, who changed their mind and why, and any remaining objections. If there's no consensus, recommend the strongest option and explain why. Include model names and thread links. Make no changes.
