# Video to GIF

Convert any video into a smooth, optimized GIF.

## Prerequisites
- `ffmpeg` and `ffprobe` in `PATH`

## Usage
```bash
./video_to_gif.sh /path/to/video.mp4 [output.gif]
```
- If `output.gif` is omitted, saves next to the input with the same name (e.g. `video.mp4` → `video.gif`).

## How It Works
- Detects the source frame rate automatically.
- Generates an optimized color palette for cleaner output.
- Uses Lanczos scaling (width preserved, height auto-adjusted).
