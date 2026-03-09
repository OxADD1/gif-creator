#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────
# greenscreen_to_gif.sh
# Converts a video/GIF with green screen background
# into a transparent animated GIF.
# ──────────────────────────────────────────────

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 /path/input.mov [output.gif]" >&2
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1 || ! command -v python3 >/dev/null 2>&1; then
  echo "Error: ffmpeg and python3 must be installed and available in PATH." >&2
  exit 1
fi

input="$1"
output="${2:-${input%.*}_transparent.gif}"

if [[ ! -f "$input" ]]; then
  echo "Error: input file '$input' not found." >&2
  exit 1
fi

# Create temp directory for frames
tmp_dir=$(mktemp -d "/tmp/greenscreen_gif_XXXXXX")
trap 'rm -rf "$tmp_dir"' EXIT

echo "▶ Extracting frames..."
ffmpeg -loglevel warning -i "$input" "$tmp_dir/frame_%04d.png"

frame_count=$(ls "$tmp_dir"/frame_*.png 2>/dev/null | wc -l | tr -d ' ')
echo "  Found $frame_count frames."

echo "▶ Detecting green screen color..."
green_hex=$(python3 -c "
from PIL import Image
img = Image.open('$tmp_dir/frame_0001.png')
w, h = img.size
pixels = [img.getpixel((x, y))[:3] for x, y in [(5,5),(w-5,5),(5,h-5),(w-5,h-5),(w//2,5),(5,h//2)]]
from collections import Counter
most_common = Counter(pixels).most_common(1)[0][0]
print(f'{most_common[0]:02x}{most_common[1]:02x}{most_common[2]:02x}')
")
echo "  Detected background color: #$green_hex"

echo "▶ Removing green screen..."
for f in "$tmp_dir"/frame_*.png; do
  ffmpeg -loglevel warning -y -i "$f" -vf "colorkey=0x${green_hex}:0.20:0.10" "${f%.png}_transparent.png"
done

echo "▶ Assembling transparent GIF..."
python3 -c "
from PIL import Image
import glob, sys

tmp_dir = '$tmp_dir'
output = '$output'

files = sorted(glob.glob(f'{tmp_dir}/frame_*_transparent.png'))
if not files:
    print('Error: no transparent frames found', file=sys.stderr)
    sys.exit(1)

frames = [Image.open(f).convert('RGBA') for f in files]

palette_frames = []
for frame in frames:
    alpha = frame.split()[3]
    p_frame = frame.convert('RGB').convert('P', palette=Image.ADAPTIVE, colors=255)
    mask = Image.eval(alpha, lambda a: 255 if a <= 128 else 0)
    p_frame.paste(255, mask)
    p_frame.info['transparency'] = 255
    palette_frames.append(p_frame)

palette_frames[0].save(
    output,
    save_all=True,
    append_images=palette_frames[1:],
    duration=42,
    loop=0,
    disposal=2,
    transparency=255
)
print(f'  {len(palette_frames)} frames assembled.')
"

echo "✅ Created: $output"
