import subprocess, tempfile, os, glob

def pick_candidate_frames(video_path: str) -> list[str]:
    outdir = tempfile.mkdtemp(prefix="frames_")
    cmd = [
        "ffmpeg","-hide_banner","-loglevel","error","-i",video_path,
        "-vf","fps=6,select='gt(scene,0.08)'","-vsync","vfr",
        os.path.join(outdir,"f_%04d.png")
    ]
    subprocess.run(cmd, check=True)
    return sorted(glob.glob(os.path.join(outdir,"f_*.png")))

