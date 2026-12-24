# The app

One installable app: a landing page at `/` lists the games, each at its own path. Run every command from `web/`.

- **Kachuful** (`/kachuful`): the Judgement card game.
- **Kaali Teeri** (`/kaali-teeri`): 3 of Spades. 4–10 players with the deck taken out to deal evenly, the winning bid
  recorded (quick mode) or the full auction, trump and called partner cards, either side's points, slots and sweeps,
  First to 1000, history, leaderboard, player stats and head-to-head; phone and large-screen layouts.
- **Spades** (`/spades`): partnership Spades, scored on one phone, or played online with the server dealing.
- **Ishaara** (`/ishaara`): a two-team word game, Sun against Moon, that the server runs. The table screen shows 25
  words; each team's clue-giver sees the key on their own phone and sends one word and a number; guessers pick on the
  table. Typed clues are checked against the words still face down, the other clue-giver can rule a clue out, an
  optional turn timer, best of 3, history with clue logs, leaderboard, player stats and head-to-head. Signed in and
  online only.

Kachuful: guided seating, automatic dealer, trump and card-count rotation, the dealer's bid restriction, a live leaderboard, undo and winner stats, a history of every game, boards, player pages, achievements, daily awards, seasons and Wrapped. Signed in (invite only), games sync to the server and count on a global board, with live and recap links. React, TypeScript, Tailwind, Framer Motion. Works fully offline signed out; installs to the home screen.

## Scripts

| Command                                 | What it does                                                                |
| --------------------------------------- | --------------------------------------------------------------------------- |
| `npm run dev`                           | Dev server; `/api`, `/r`, `/l` go to a local backend on :8000               |
| `npm run dev:mock`                      | Dev server with the in-memory API (`tools/mock-api`)                        |
| `npm run build`                         | Typecheck, then production build with the service worker                    |
| `npm run preview`                       | Serve the build                                                             |
| `npm test`                              | Vitest (domain, state, hooks, React flows)                                  |
| `npm run test:coverage`                 | Same, with coverage for every game's `domain/` and `src/people`             |
| `npm run test:e2e`                      | Playwright against a fresh build (uses installed Chrome locally)            |
| `npm run lint` · `typecheck` · `format` | ESLint, `tsc`, Prettier (rewrites files; `format:check` only checks)        |
| `npm run verify`                        | Format check, lint, typecheck and unit tests: run before every commit       |
| `npm run perf:budget`                   | First-load JS, CSS and lazy chunks against `tools/budget.json` (CI runs it) |

**Backend.** The API is in [`../api`](../api/README.md); the API as built (its routes and schemas) is the contract. To run it locally: `cd ../api && cp .env.example .env && make dev`, then `uv run python -m app.cli seed-demo --reset`. `npm run dev` proxies `/api`, `/r` and `/l` to it (`BAITHAK_API` changes the target) and must run on `localhost:5173`, the backend's `APP_ORIGIN`.

**Accounts.** The backend's demo seed and the mock API have the same accounts: `admin@baithak.test` / `admin-demo` (Jay, admin), `riya@baithak.test` / `riya-demo`, `kabir@baithak.test` / `kabir-demo`, and players Asha, Om, Neha, Dev, Zoya and Ishan (`<name>@baithak.test`).

**e2e against the backend.** `npm run test:e2e` uses the mock. `E2E_API=local npx playwright test` runs the online specs (accounts, sync, global, share, photos, ishaara-play) against the local backend, serving the app on `localhost:5173`, resetting the demo data before each test, one test at a time. The API's golden fixtures come from [`contract/`](contract/README.md).

Lighthouse: `node tools/lighthouse.mjs`.

**Hosting:** [how nginx and Cloudflare serve the build](docs/codebase/HOSTING.md).

**Screenshots of every screen** (phone, tablet, desktop; signed out and signed in) for design review: start the backend, then `npx playwright test -c tools/screens`. They land in `screenshots/` (not committed), with `screenshots/overflow.txt` listing anything wider than the screen. **Smoothness:** `npm run build && node tools/trace.mjs` reports long tasks and, per transition, frames that missed 60 Hz at 4× CPU throttle (`CPU=6` for a slower phone), in `reports/lighthouse/trace-summary.md`.

## Docs

[Contributing](docs/codebase/CONTRIBUTING.md) · [Architecture](docs/codebase/ARCHITECTURE.md) · [Design system](docs/codebase/DESIGN-SYSTEM.md) · [To do](../docs/TODO.md) · [Manual test checklist](docs/MANUAL-TEST.md)

**Deploys.** Every push to `main` deploys to production if the app changed (`.github/workflows/deploy.yml`). Web CI (`web-ci.yml`) runs the format check, lint, typecheck, unit tests, the build, the bundle budget and then the e2e suite.
