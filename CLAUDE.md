@AGENTS.md

## Claude Code
- Shared rules live in `AGENTS.md`; add only Claude-specific notes here. When a mistake repeats, add one short line to the right file.
- Project cloud threads do not run `.claude/settings.json` hooks, permission rules or `env`, so the rules in `AGENTS.md` are what protects them.
- Keep context small: search before reading, never dump `package-lock.json` or images, and do not rerun a check that passed on unchanged files.

## Compact instructions
When compacting, keep: the task and the owner's approvals or refusals, branch and HEAD SHA, changed files, check results (including failures), and the next step.
