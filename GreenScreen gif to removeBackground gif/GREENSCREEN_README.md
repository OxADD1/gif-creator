# Green Screen to Transparent GIF

Remove a green screen background from any video or GIF and create a **transparent animated GIF**.

## Prerequisites
- `ffmpeg` in `PATH`
- `python3` with `Pillow` (`pip3 install Pillow`)

## Usage
```bash
./greenscreen_to_gif.sh /path/to/input.mov [output.gif]
```
- If `output.gif` is omitted, saves as `input_transparent.gif`.

## How It Works
1. **Frame extraction** — Extracts all frames via ffmpeg.
2. **Auto color detection** — Samples corners of the first frame to detect the green screen color.
3. **Background removal** — Removes the detected color using ffmpeg's `colorkey` filter.
4. **GIF assembly** — Reassembles frames into a transparent animated GIF using Pillow with `disposal=2`.

All temporary files are cleaned up automatically.
