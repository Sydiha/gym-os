---
name: verify
description: Run the smallest set of checks that proves a GYM OS change works, and report the evidence. Use after editing code or config, before committing, or when asked to verify.
---

1. Scope: `git status --short` and `git diff --stat origin/main...HEAD`.
2. Docs or `.claude/` only: no npm checks. Check links and paths you changed, then stop.
3. Otherwise run `bash scripts/ensure-deps.sh`, then by what changed:

| Changed | Run |
| --- | --- |
| `src/domain`, `src/state` | `npm run typecheck`; `npx vitest related --run <files>` |
| `src/features`, `src/ui`, styles, `App.tsx` | the row above; `npm run build`; the matching specs: `npm run test:smoke -- tests/<name>.spec.ts --trace off` |
| `package*.json`, Vite/TS/Vitest/Playwright config, `public/`, `index.html` | everything CI runs (`.github/workflows/ci.yml`, job `verify`) |

- In Claude cloud, do not install a browser: prefix Playwright with `PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/opt/pw-browsers/chromium`.
- For a visible change, also open the built app (`npm run preview`) at phone and desktop widths and look at it, in Arabic RTL, with isolated test data.
- Never run `scripts/verify-production.mjs` as proof of a branch; it checks the live site.
- After a failure, rerun only what failed.

Report: commit SHA, each command with pass/fail counts, what was not run and why.
