# Baithak: working notes

Baithak (https://play.vectanix.com) is a set of mobile-first scorekeepers for table games. One repo, two sides:

| Folder              | What                                                              | Its own rules                        |
| ------------------- | ----------------------------------------------------------------- | ------------------------------------ |
| `web/`              | the app: Vite, React 18, TypeScript (npm)                         | [`web/CLAUDE.md`](web/CLAUDE.md)     |
| `api/`              | the backend: FastAPI, PostgreSQL 16, Python 3.12 (uv)             | [`api/CLAUDE.md`](api/CLAUDE.md)     |
| `docs/TODO.md`      | the one to-do list                                                |                                      |
| `.github/workflows` | `web-ci.yml`, `api-ci.yml` and `deploy.yml`, which calls the two  |                                      |

Read the side's own file before working in it. Run each side's commands from its folder; there is no root `package.json`.

## Changing both sides

- **The API as built is the contract** (its routes and schemas, `/api/docs` when running). Never change it silently: say what changes and why before building it.
- **An API change and the app change that uses it go in one commit**, or in commits pushed together. There is no `backend-requests.md` any more.
- **The API must keep working for the app version before it.** Phones run a cached copy of the app until it updates itself, and a deploy puts the API live first.
- Golden fixtures: the app writes `web/contract/fixtures`; copy them to `api/tests/fixtures` and update its `VERSION.md`.

## Rules for both sides

- **Git:** work on `main`. Never push, force or touch CI or its secrets unless asked. Conventional Commits, one concern each, no co-author trailer.
- **Every push to `main` deploys** what changed since the last successful deploy (`.github/scripts/changed.sh`): the API, then the app. There is no staging. The side you changed must be green (`npm run verify` in `web/`, `make verify` in `api/`) before a push. The e2e suite runs in Web CI and does not hold a deploy back, so check that it passed too.
- **No new dependency** without asking first.
- **No temporary fixes.** Fix the root cause or say the fix belongs elsewhere.
- **Game rules and scoring never change** without a failing characterisation test first.
- **Comments: 1–3 lines**, non-obvious _why_ only.
- Touching more than ~3 files: outline the plan first.
- **`docs/TODO.md` is the repo's to-do list; keep it current.** Read it at the start of a task. When work is left undone (a follow-up, a skipped check, a known failure), add it there before finishing; when an item is done, remove it.
- **Working docs are temporary:** a task's plan (`docs/<TASK>-PLAN.md`) is written for the task. Delete it once the feature is built, tested and committed. Never commit it, and keep no other changelog or handoff file.
- Say plainly when something is stubbed, mocked or unverified.
- **Progress:** on a multi-step plan, report where the whole plan stands as a percentage at least every 5% (and what's next).
- **Parallel agents:** whenever pieces of work don't conflict (different files, web vs API, independent screens, research vs build), run them as parallel subagents (2, 4 or 6 at once) instead of one after another. Give each a narrow brief with the files it owns, and review what each returns before building on it.
