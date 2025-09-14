# SC Hauling Optimizer (Monorepo)

- Rails 8 web app (Hotwire, Tailwind+Flowbite, Solid Queue, Redis, Cloudinary)
- Python Flask microservice for video parsing and route optimization
- Docker-first: local dev via docker-compose, production via Heroku (two apps)

## Layout

```
apps/
  rails/      # Rails app (scaffold locally, see apps/rails/README.md)
  python/     # Flask service (ready, stubbed)
infra/
  docker-compose.yml
  heroku/
packages/
  shared/schemas.md
```

## Quick Start (dev)

```
cp apps/python/.env.example apps/python/.env
cp apps/rails/.env.example apps/rails/.env
cd infra
docker compose up --build
```

Use the Python service at `http://localhost:8000`:
- `GET /health` returns `{ ok: true }`
- `POST /parse_video` and `/optimize` accept/return JSON (see `packages/shared/schemas.md`).

Rail app scaffolding instructions live at `apps/rails/README.md`.

## Heroku
- Rails app: `infra/heroku/Procfile.rails`, `app-json-rails.json`
- Python app: `infra/heroku/Procfile.python`, `app-json-python.json`

