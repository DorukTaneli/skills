---
name: council-opinion
description: Get three independent opinions in T3 Code when the user asks for the council's take or multiple model perspectives on a question, decision, or proposal.
---

# Council Opinion

Use `delegate_task` to ask all three models in parallel for a read-only opinion. Give each the same neutral question and relevant context. Present any proposal being evaluated without revealing who suggested it or your own position.

- `antigravity` → `gemini-4-neon` (`thought_level: "medium"`)
- `claudeAgent` → `claude-opus-5-6` (`effort: "medium"`)
- `codex` → `gpt-6.3-astra` (`reasoningEffort: "medium"`)

Briefly summarize each model's view by name and include its thread link. Highlight agreement and disagreement, then recommend a course of action based on the strongest arguments. Make no changes.
