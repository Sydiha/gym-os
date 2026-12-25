@AGENTS.md

## Claude Code
- `AGENTS.md` governs and holds the shared rules (roles, risk, approvals, verification); add only Claude-specific notes here. When a mistake repeats, add one short line to the right file.
- Project cloud threads do not run `.claude/settings.json` hooks, permission rules or `env`, so the rules in `AGENTS.md` are what protects them.
- A tool permission prompt (for example on `git push`) is a safeguard, not an extra project approval stage.
- Keep context small: search before reading, never dump `package-lock.json` or images, and do not rerun a check that passed on unchanged files.

## Compact instructions
When compacting, keep: the task and the owner's approvals or refusals, branch and HEAD SHA, changed files, check results (including failures), and the next step.
