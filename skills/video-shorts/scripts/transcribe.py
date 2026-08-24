#!/usr/bin/env python3
"""Transcribe a video locally with faster-whisper.

Emits <stem>.srt for ffmpeg to burn, and <stem>.txt as `[MM:SS] text` lines for the
model to read. Nothing leaves this machine and no tokens are spent here.
"""

import argparse
import os
import subprocess
import sys
import tempfile
import time
from pathlib import Path

# numba/scipy version chatter drowns the actual output
os.environ.setdefault("HF_HUB_DISABLE_PROGRESS_BARS", "1")

# Biases decoding toward the vocabulary of this channel. Measurably fixes proper
# nouns ("hello world" -> "Hello World"). It will not fix terms whose spoken form
# is genuinely ambiguous: `javac` is pronounced "java see" and transcribes that way.
# Proofread the cues for a clip before burning them in.
JAVA_PROMPT = (
    "Java, JDK, IntelliJ IDEA, Maven, Gradle, javac, JVM, bytecode, boolean, int, byte, "
    "short, long, float, double, char, String, class, interface, record, "
    "public static void main, System.out.println, sysout, psvm, HelloWorld.java, "
    "Spring Boot, Docker, compile, runtime, virtual threads."
)


def probe_duration(video: Path) -> float:
    out = subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration",
         "-of", "csv=p=0", str(video)],
        capture_output=True, text=True, check=True,
    )
    return float(out.stdout.strip())


def extract_audio(video: Path, wav: Path) -> None:
    subprocess.run(
        ["ffmpeg", "-y", "-v", "error", "-i", str(video),
         "-vn", "-ac", "1", "-ar", "16000", str(wav)],
        check=True,
    )


def srt_timestamp(seconds: float) -> str:
    ms = int(round(seconds * 1000))
    hours, ms = divmod(ms, 3_600_000)
    minutes, ms = divmod(ms, 60_000)
    secs, ms = divmod(ms, 1000)
    return f"{hours:02d}:{minutes:02d}:{secs:02d},{ms:03d}"


def short_timestamp(seconds: float, with_hours: bool) -> str:
    total = int(seconds)
    hours, rem = divmod(total, 3600)
    minutes, secs = divmod(rem, 60)
    if with_hours:
        return f"{hours}:{minutes:02d}:{secs:02d}"
    return f"{minutes:02d}:{secs:02d}"


def write_srt(segments, path: Path) -> None:
    with path.open("w", encoding="utf-8") as handle:
        for index, segment in enumerate(segments, start=1):
            handle.write(f"{index}\n")
            handle.write(f"{srt_timestamp(segment.start)} --> {srt_timestamp(segment.end)}\n")
            handle.write(f"{segment.text.strip()}\n\n")


def write_transcript(segments, path: Path, duration: float) -> None:
    with_hours = duration >= 3600
    with path.open("w", encoding="utf-8") as handle:
        for segment in segments:
            stamp = short_timestamp(segment.start, with_hours)
            handle.write(f"[{stamp}] {segment.text.strip()}\n")


def human_size(path: Path) -> str:
    size = path.stat().st_size
    if size < 1024:
        return f"{size}B"
    if size < 1024 * 1024:
        return f"{size / 1024:.1f}K"
    return f"{size / (1024 * 1024):.1f}M"


def main() -> int:
    parser = argparse.ArgumentParser(description="Transcribe a video with faster-whisper (CPU).")
    parser.add_argument("video", type=Path)
    parser.add_argument("--model", default="small", choices=["tiny", "base", "small", "medium"])
    parser.add_argument("--outdir", type=Path, default=None)
    parser.add_argument("--threads", type=int, default=8)
    parser.add_argument("--prompt", default=JAVA_PROMPT, help="vocabulary bias; '' to disable")
    args = parser.parse_args()

    if not args.video.is_file():
        print(f"No such video: {args.video}", file=sys.stderr)
        print("Next: pass a path to an existing .mp4/.mkv/.mov", file=sys.stderr)
        return 1

    outdir = args.outdir or args.video.parent
    outdir.mkdir(parents=True, exist_ok=True)
    stem = args.video.stem
    srt_path = outdir / f"{stem}.srt"
    txt_path = outdir / f"{stem}.txt"

    duration = probe_duration(args.video)

    from faster_whisper import WhisperModel

    started = time.time()
    with tempfile.TemporaryDirectory() as tmp:
        wav = Path(tmp) / "audio.wav"
        extract_audio(args.video, wav)
        model = WhisperModel(
            args.model, device="cpu", compute_type="int8", cpu_threads=args.threads
        )
        segments, info = model.transcribe(
            str(wav), beam_size=1, vad_filter=True, initial_prompt=args.prompt or None
        )
        segments = list(segments)
    elapsed = time.time() - started

    if not segments:
        print("0 segments — no speech detected.", file=sys.stderr)
        print(f"Next: check the audio track with `ffplay {args.video}`", file=sys.stderr)
        return 1

    write_srt(segments, srt_path)
    write_transcript(segments, txt_path, duration)

    words = sum(len(s.text.split()) for s in segments)
    ratio = duration / elapsed if elapsed else 0

    print(
        f"Transcribed {duration/60:.1f}min → {len(segments)} segments · {words} words "
        f"· lang={info.language} · {elapsed:.0f}s elapsed ({ratio:.1f}x realtime)"
    )
    print()
    print(f"  {srt_path}  ({human_size(srt_path)})")
    print(f"  {txt_path}  ({human_size(txt_path)})")
    print()
    print(f"Next: read {txt_path.name} and choose clips, then run render-short.sh per clip")
    return 0


if __name__ == "__main__":
    sys.exit(main())
