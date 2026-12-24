# GYM OS (OS SYLVAR)

Arabic RTL, local-first fitness PWA: React 19, TypeScript, Vite, Workbox. No backend, accounts, analytics or external APIs. See `README.md` for scope; do not repeat it here.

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
- UI text is Arabic and RTL.
- No new runtime dependency, external service or paid resource without the owner's approval.

## Governance
- Work on a branch and open one PR to `main`. Only the owner approves merging.
- A push to `main` is a release: the live Cloudflare Pages site is expected to serve that commit. Never push to `main`, merge or deploy without the owner's explicit approval.
- Do not touch other branches, open PRs or repositories that the task does not name.

## Secrets and risky operations
- The app needs no secrets. Do not read, print or commit `.env*`, keys, tokens or a user's `gym-os-backup*.json` (personal health data).
- Ask before force-pushing, rewriting history, deleting branches or files you did not create, or running `wrangler`.
- Never disable or skip a test to get green.
