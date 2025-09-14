import os, tempfile, time, requests
from flask import Flask, request, jsonify
from frames import pick_candidate_frames
from ocr import parse_missions_from_frames
from optimize import compute_route_plan

app = Flask(__name__)

@app.get("/health")
def health():
    return jsonify({"ok": True, "ts": time.time()})

def download_cloudinary(url: str) -> str:
    r = requests.get(url, stream=True, timeout=60); r.raise_for_status()
    fd, path = tempfile.mkstemp(suffix=".mp4"); os.close(fd)
    with open(path, "wb") as f:
        for chunk in r.iter_content(1024*1024): f.write(chunk)
    return path

@app.post("/parse_video")
def parse_video():
    payload = request.get_json(force=True)
    video_path = download_cloudinary(payload["cloudinary_url"])
    frames = pick_candidate_frames(video_path)  # list[str]
    missions = parse_missions_from_frames(frames, patch=payload.get("patch"))
    return jsonify({"missions": missions})

@app.post("/optimize")
def optimize():
    payload = request.get_json(force=True)
    route = compute_route_plan(ship_id=payload["ship_id"], missions=payload["missions"])
    return jsonify(route)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", 8000)), debug=True)

