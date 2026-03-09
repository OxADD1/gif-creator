# Creating GIF – Toolkit

A collection of scripts to create transparent animated GIFs from scratch.

---

## Workflow: From Image to Transparent GIF

### Step 1 – Create an Image (e.g. with AI)

Create an image with the desired subject. **Important:** The prompt must explicitly specify a **green screen background**.

> **Example prompt:**
> *"A cartoon cat waving, on a bright green screen background"*

The green background will be automatically removed later.

### Step 2 – Create a Video

Turn the image into a short video/animation (e.g. using an animation tool or AI video generator).

### Step 3 – Convert Video to GIF

```bash
./Video\ to\ GIF/video_to_gif.sh /path/to/video.mp4
```

The script automatically detects the frame rate and creates an optimized GIF.

### Step 4 – Remove Unnecessary Frames (Mac Preview)

A GIF created from a video usually has far too many frames. Here's how to trim it:

1. Open the GIF in **Preview**
2. All individual frames are shown in the sidebar
3. **Select and delete** the frames you don't need
4. Save → you now have a shorter GIF with green screen

### Step 5 – Remove Green Screen

```bash
./GreenScreen\ gif\ to\ removeBackground\ gif/greenscreen_to_gif.sh /path/to/short.gif
```

The script automatically detects the background color and creates a **transparent GIF**.

---

## Tools

| Tool | Folder | Description |
|---|---|---|
| **Video to GIF** | `Video to GIF/` | Convert any video into a clean, smooth GIF |
| **Green Screen Removal** | `GreenScreen gif to removeBackground gif/` | Remove green screen and create transparent GIFs |

## Prerequisites
- `ffmpeg` and `ffprobe` available in `PATH`
- `python3` with `Pillow` (`pip3 install Pillow`) – only for Green Screen Removal

## Tips
- Trim your video before conversion for smaller GIFs.
- For very large inputs, consider resizing first in your video editor to reduce file size.
