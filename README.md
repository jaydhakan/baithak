# Baithak

Scorekeepers for the games played around one table, at [play.vectanix.com](https://play.vectanix.com): Kachuful,
Kaali Teeri, Spades and Ishaara. Works offline signed out; signed in (invite only), games sync and count on shared
boards.

- [`web/`](web/README.md): the app (Vite, React, TypeScript).
- [`api/`](api/README.md): the backend (FastAPI, PostgreSQL).

## Run it locally

```sh
cd api && cp .env.example .env && make dev    # Postgres in Docker, migrations, API on :8000
cd web && npm install && npm run dev          # the app on localhost:5173, proxying /api to it
```

`npm run dev:mock` in `web/` runs the app alone, with an in-memory API.

## Deploys

Every push to `main` checks and deploys whichever side changed, the API first (`.github/workflows/deploy.yml`). "Run
workflow" in the Actions tab redeploys either side by hand. Changes outside `web/`, `api/` and `.github/` deploy nothing.

The API lived in `jaydhakan/baithak-api` until December 2026. Its history is here under `api/`, with new commit ids.

[Working notes](CLAUDE.md) · [To do](docs/TODO.md) · [License](LICENSE)
