# GYM OS (OS SYLVAR)

This file governs how the project is run. If `CLAUDE.md`, a skill or a setting disagrees with it, this file wins, but never to skip a stricter safeguard.

Arabic RTL, local-first fitness PWA: React 19, TypeScript, Vite, Workbox. No backend, accounts, analytics or external APIs. See `README.md` for scope; do not repeat it here.

## Roles
- **ChatGPT**: states the wanted outcomes, acceptance criteria, risks and priorities.
- **Claude Code**: chooses how to implement; codes, tests and verifies its own work.
- **Codex**: independent review, only when needed; never a required step.
- **GitHub**: the source of truth.
- **Owner**: approves sensitive operations, merging and deployment.

## Risk
Classify by the impact of a change, not its size.
- **Low risk** (anything not listed below): implement directly and open a PR; no prior approval.
- **Sensitive**: present a plan and get the owner's approval before implementing.
  - data structure, storage keys or data migration;
  - backup or restore behaviour;
  - handling of health data or privacy;
  - the approved visual identity;
  - new dependencies, external services or costs;
  - hosting, permission or security settings.

Do not add mandatory approval or review stages beyond these, and do not widen a task's scope without need.

## Verification
- Claude Code runs the functional checks and tests before handing work over.
- Visual changes are also checked by eye at phone and desktop widths.
- When data is needed, use isolated test data (a fresh browser profile or made-up records), never the owner's data or backups.

## Map
- `src/domain` pure rules and types; `src/state` persistence and migrations; `src/features` views; `src/ui` shared components.
- Unit tests sit next to sources (`src/**/*.test.ts[x]`); Playwright specs are in `tests/`.
- `scripts/` asset, security-header and production checks. CI: `.github/workflows/ci.yml`.

## Commands
- `bash scripts/ensure-deps.sh` installs dependencies only when missing or stale. Run it before the first npm command, not at session start.
- `npm run typecheck`, `npm test`, `npm run build`, `npm run test:smoke` (needs a fresh `dist/`).
- Pick the checks with the `verify` skill; hand work over with the `handoff` skill.

## Invariants
- User data is device-local: IndexedDB `gym-os-personal` (Personal) and localStorage `gym-os-v1.2-demo` (Demo) stay isolated. Never rename these keys; changes to stored shapes need a migration that keeps old data and old backups readable, with tests.
- The app stays local-first.
- UI text is Arabic and RTL.

## Governance
- Work on a branch and open one PR to `main`. State in the PR whether the change is low risk or sensitive. Only the owner approves merging.
- A push to `main`, including a merge, is a release: the live Cloudflare Pages site deploys that commit automatically. Never push to `main`, merge or deploy without the owner's explicit approval.
- Do not touch other branches, open PRs or repositories that the task does not name.

## Secrets and risky operations
- The app needs no secrets. Do not read, print or commit `.env*`, keys, tokens or a user's `gym-os-backup*.json` (personal health data).
- Ask before force-pushing, rewriting history, deleting branches or files you did not create, or running `wrangler`.
- Never disable or skip a test to get green.
