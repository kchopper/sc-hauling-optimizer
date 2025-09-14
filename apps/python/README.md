# Flask OCR/Optimizer Service

- Endpoints: `/health`, `/parse_video`, `/optimize`
- Expects Cloudinary-hosted video URL in `/parse_video`.

Run locally:

```
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
FLASK_APP=app.py flask run -p 8000
```

Docker:

```
docker build -t sc-haul-py .
docker run --rm -p 8000:8000 sc-haul-py
```

