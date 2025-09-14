# Rails App (Hotwire + Tailwind + Flowbite)

This directory will host the Rails 8 app.

Suggested generation (locally):

```
cd apps/rails
rails new . --database=postgresql --css=tailwind --javascript=esbuild
bundle add solid_queue redis rack-attack faraday cloudinary dotenv-rails
bin/rails turbo:install stimulus:install
```

After generating, wire up:
- Models & migrations from the root spec
- Uploads controller with Cloudinary widget
- Jobs: `Video::ParseJob`, `OptimizeJob` calling `ENV["PY_API_URL"]`
- Redis for cache and Action Cable

Docker: see `../Dockerfile` and `infra/docker-compose.yml`.

