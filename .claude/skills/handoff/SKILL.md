---
name: handoff
description: Write a short handoff so another session or person can continue the work. Use when pausing, finishing, switching threads, or when context is getting long.
---

Gather only facts you can check: `git status -sb`, `git rev-parse HEAD`, `git log --oneline origin/main..HEAD`, the PR number if any.

Put this in the reply or the PR description (not in a new committed file unless asked), under 25 lines:

- **Goal** and the owner's approvals or refusals
- **State**: branch, HEAD SHA, pushed or not, PR
- **Done**: what changed
- **Evidence**: checks run and their results
- **Open**: failures, limits, untried ideas
- **Next step**: one concrete action

Never include secrets, personal data or log dumps.
