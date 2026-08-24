#!/usr/bin/env python3
"""Build a clip-local ASS subtitle file from a slice of a master SRT.

Two reasons this emits ASS rather than passing the SRT to ffmpeg's `force_style`:

1. ffmpeg's `subtitles` filter ignores `-ss`, so a clip cut from 07:12 would burn in
   the captions from 00:00. Cues are rebased to the clip's own timeline.
2. `force_style` values are interpreted in the subtitle script's coordinate space.
   An SRT carries no header, so libass falls back to 384x288 and a MarginV meant for
   a 1920-tall canvas lands off-frame. Declaring PlayResX/PlayResY makes every
   position and size a real pixel.

Usage: make_captions.py <master.srt> <start> <end> <out.ass> [options]
       start/end accept seconds, MM:SS, or HH:MM:SS
"""

import argparse
import re
import sys
from pathlib import Path

CUE = re.compile(
    r"(\d{2}):(\d{2}):(\d{2}),(\d{3})\s*-->\s*(\d{2}):(\d{2}):(\d{2}),(\d{3})"
)

HEADER = """[Script Info]
ScriptType: v4.00+
PlayResX: {width}
PlayResY: {height}
WrapStyle: 0
ScaledBorderAndShadow: yes

[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
Style: Caption,{font},{caption_size},{white},{white},{black},{black},1,0,0,0,100,100,0,0,1,3,0,2,90,90,{caption_margin},1
Style: Hook,{font},{hook_size},{accent},{accent},{black},{black},1,0,0,0,100,100,0,0,1,0,0,8,80,80,{hook_margin},1

[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
"""


def parse_time(value: str) -> float:
    if ":" not in value:
        return float(value)
    seconds = 0.0
    for part in value.split(":"):
        seconds = seconds * 60 + float(part)
    return seconds


def ass_time(seconds: float) -> str:
    centis = int(round(seconds * 100))
    hours, centis = divmod(centis, 360_000)
    minutes, centis = divmod(centis, 6_000)
    secs, centis = divmod(centis, 100)
    return f"{hours}:{minutes:02d}:{secs:02d}.{centis:02d}"


def hex_to_ass(value: str) -> str:
    h = value.lstrip("#")
    return f"&H00{h[4:6]}{h[2:4]}{h[0:2]}".upper()


def escape(text: str) -> str:
    text = text.replace("\\", "\\\\").replace("{", "(").replace("}", ")")
    return "\\N".join(line.strip() for line in text.splitlines() if line.strip())


def parse_blocks(text: str):
    for block in re.split(r"\n\s*\n", text.strip()):
        match = CUE.search(block)
        if not match:
            continue
        lines = [line for line in block.splitlines() if line.strip()]
        g = [int(x) for x in match.groups()]
        start = g[0] * 3600 + g[1] * 60 + g[2] + g[3] / 1000
        end = g[4] * 3600 + g[5] * 60 + g[6] + g[7] / 1000
        body = lines[2:] if lines[0].strip().isdigit() else lines[1:]
        yield start, end, "\n".join(body)


def main() -> int:
    parser = argparse.ArgumentParser(add_help=True)
    parser.add_argument("master")
    parser.add_argument("start")
    parser.add_argument("end")
    parser.add_argument("out")
    parser.add_argument("--hook", default="")
    parser.add_argument("--font", default="DejaVu Sans")
    parser.add_argument("--accent", default="#2563eb")
    parser.add_argument("--width", type=int, default=1080)
    parser.add_argument("--height", type=int, default=1920)
    parser.add_argument("--caption-size", type=int, default=52)
    parser.add_argument("--caption-margin", type=int, default=420)
    parser.add_argument("--hook-size", type=int, default=64)
    parser.add_argument("--hook-margin", type=int, default=300)
    args = parser.parse_args()

    source = Path(args.master)
    if not source.is_file():
        print(f"No such SRT: {args.master}", file=sys.stderr)
        return 1

    start, end = parse_time(args.start), parse_time(args.end)
    if end <= start:
        print(f"end ({end}s) must be after start ({start}s)", file=sys.stderr)
        return 1

    span = end - start
    cues = []
    for cue_start, cue_end, body in parse_blocks(source.read_text(encoding="utf-8")):
        if cue_end <= start or cue_start >= end:
            continue
        cues.append((max(0.0, cue_start - start), min(span, cue_end - start), body))

    if not cues:
        print(f"No cues overlap {args.start}..{args.end}", file=sys.stderr)
        return 1

    header = HEADER.format(
        width=args.width,
        height=args.height,
        font=args.font,
        caption_size=args.caption_size,
        caption_margin=args.caption_margin,
        hook_size=args.hook_size,
        hook_margin=args.hook_margin,
        white=hex_to_ass("#FFFFFF"),
        black=hex_to_ass("#000000"),
        accent=hex_to_ass(args.accent),
    )

    with Path(args.out).open("w", encoding="utf-8") as handle:
        handle.write(header)
        if args.hook:
            handle.write(
                f"Dialogue: 0,{ass_time(0)},{ass_time(span)},Hook,,0,0,0,,{escape(args.hook)}\n"
            )
        for cue_start, cue_end, body in cues:
            handle.write(
                f"Dialogue: 0,{ass_time(cue_start)},{ass_time(cue_end)},"
                f"Caption,,0,0,0,,{escape(body)}\n"
            )

    print(f"{len(cues)} cues → {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
