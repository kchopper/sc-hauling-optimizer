# Rails App (Hotwire + Tailwind + Solid Queue)

Rails 8 app scaffolded. Key pieces added:

- Models/migrations: Upload, Mission, MissionLeg, Route, Ship, Location
- Controllers: Uploads (new/create/show/optimize), Routes (show)
- Jobs: Video::ParseJob (calls Python /parse_video), OptimizeJob (calls /optimize)
- Tailwind CSS via tailwindcss-rails
- Redis cache store configurable via `REDIS_URL`
- Rack::Attack basic throttle

Dev quick start:

```
cp .env.example .env
bin/rails db:prepare
bin/rails db:seed
bin/rails server # or foreman start -f Procfile.dev
```

Environment:
- DATABASE_URL, REDIS_URL, PY_API_URL
- Cloudinary: CLOUDINARY_CLOUD_NAME, CLOUDINARY_API_KEY, CLOUDINARY_API_SECRET

Pages:
- /uploads/new → Cloudinary upload widget → create Upload → enqueues Video::ParseJob
- /uploads/:id → review missions + Optimize form
- /routes/:id → results page
