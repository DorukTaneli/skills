---
name: council-review-loop
description: Use the council to review changes, fix issues, and verify fixes when the user asks for council-review-loop.
---

# Council Review Loop

## Review

Use the `council` skill with `high` reasoning effort (or `xhigh` where supported for high-risk changes) to review the changes.

Ask reviewers to include `file:line`, severity (`Critical` / `Medium` / `Minor`), and a concrete failure scenario for each finding.
Avoid overengineering and scope creep.

## Fix

Fix the issues you agree with locally (`Critical` / `Medium`, or `Minor` when multiple reviewers independently flag it) and run relevant verification.

## Re-check

For any `Critical` or `Medium` findings, ask the original reviewers to verify your fixes or reconsider their findings based on your reasoning.
