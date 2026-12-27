---
name: download-social-media
description: Use this skill (also matching /download-social-media) whenever the user wants to view public social media pages/profiles, inspect metadata, download Reels, Shorts, long-form videos, carousels, audio, or subtitles from Instagram, YouTube, Facebook, TikTok, X, or Reddit, and analyze them (transcripts, key frames, OCR, pacing) using free open-source tools (yt-dlp, gallery-dl, instaloader, cobalt, mcp-video-analyzer, claudetube, watchreel, yt-dlp-mcp).
---
# Social Media Page Viewer, Downloader & Analyzer (`/download-social-media`)

A free, open-source toolkit for **inspecting public social media pages, downloading Reels/Shorts/long-form videos/carousels, and analyzing them** (transcripts, key frames, on-screen OCR, hooks, and pacing) across **YouTube, Instagram, Facebook, TikTok, X, and Reddit**.

## Guardrails & Fair-Use Rules

1. **Public & Authorized Content Only:** Only fetch public pages/posts or content you own/have permission to analyze. Never bypass DRM, paywalls, or private-account access controls.
2. **Analyze & Learn, Don't Plagiarize:** Use downloaded clips for research, reference teardowns, captions/transcript analysis, or editing your own footage—never re-upload someone else's copyrighted video as your own.
3. **Supply-Chain Safety:** Inspect third-party MCP servers or scripts before running; prefer official PyPI/GitHub/Docker releases (`yt-dlp`, `instaloader`, `gallery-dl`, `imputnet/cobalt`).

---

## Mode Router

| User Goal | Mode | Primary Tooling |
| :--- | :--- | :--- |
| **Inspect a YouTube channel, IG profile, or FB page** | **1. Page & Metadata Inspection** | `yt-dlp --dump-json` / `--flat-playlist`, `instaloader` |
| **Download Reel / Short / Long Video / Audio** | **2. Media Download** | [scripts/social_media_fetch.sh](./scripts/social_media_fetch.sh) (`yt-dlp`, `cobalt`) |
| **Download IG Carousels / Photos / Galleries** | **3. Carousel & Image Download** | `gallery-dl`, `instaloader` |
| **Watch & Analyze Video (Transcript + Frames + OCR)** | **4. AI Video Understanding** | `mcp-video-analyzer`, `watchreel`, `claudetube`, `faster-whisper` + `ffmpeg` |
| **Clone Style or Edit Downloaded Clip** | **5. Handoff to Editing** | Pass local file to `/video-editing-ultimate-for-social-media` |

---

## Step-by-Step Workflows

### Mode 1: Inspect Public Pages & Profiles (Without Heavy Downloads)
- **YouTube Channel / Playlist list:**
  ```bash
  bash scripts/social_media_fetch.sh inspect-list "https://www.youtube.com/@handle/shorts" 15
  ```
- **Single Video / Reel Metadata (Title, Views, Duration, Description, Formats):**
  ```bash
  bash scripts/social_media_fetch.sh info "<url>"
  ```
- **Instagram Public Profile Metadata + Captions:**
  ```bash
  instaloader --no-videos --no-pictures --metadata-json <username>
  ```

### Mode 2: Download Any Reel, Short, Long-Form Video, or Audio
- **Best MP4 Video (YouTube, IG Reels, Facebook Reels/Watch, TikTok, X):**
  ```bash
  bash scripts/social_media_fetch.sh video "<url>" ./downloads
  ```
- **Audio Only (MP3/M4A for podcast/music analysis):**
  ```bash
  bash scripts/social_media_fetch.sh audio "<url>" ./downloads
  ```
- **Subtitles / Transcripts Only (No video download):**
  ```bash
  bash scripts/social_media_fetch.sh subs "<url>" ./downloads
  ```
- **Self-Hosted Web/API Alternative:** Deploy **`imputnet/cobalt`** via Docker for a clean local web UI & API across YouTube, IG, FB, TikTok, and X.

### Mode 3: Download Carousels, Photos & Full Galleries
- **Instagram / X / Reddit Carousels & Images:**
  ```bash
  bash scripts/social_media_fetch.sh gallery "<url>" ./downloads
  ```
- **Instagram Profile Archive (Reels + Posts + Captions):**
  ```bash
  instaloader --no-compress-json --dirname-pattern="./downloads/{profile}" <username>
  ```

### Mode 4: Analyze Content (Transcript + Key Frames + OCR)
1. **Via MCP Servers (Recommended for AI Agents):**
   - **`guimatheus92/mcp-video-analyzer`** — One-shot transcripts + key frames + OCR + metadata across YouTube, Instagram, Facebook, TikTok, X.
   - **`chevgan/watchreel`** — High-accuracy OCR and fast-flash detection (0.08–0.5s cuts) with zero hallucinated speech on music Reels.
   - **`thoughtpunch/claudetube`** — 59-tool MCP (`yt-dlp` + `faster-whisper` + on-demand frame extraction).
2. **Via Local CLI Fallback:**
   - Extract storyboard frames: `bash scripts/social_media_fetch.sh frames ./downloads/clip.mp4 ./downloads/frames.jpg`
   - Transcribe speech: `faster-whisper` or `whisperx ./downloads/clip.mp4 --output_format all`
   - Hand off to **`/video-editing-ultimate-for-social-media`** for full `teardown.md` + `style.json` reverse-engineering.

---

## References
- Full repo catalog, MCP configurations, and platform notes: [references/download-and-analysis-stack.md](./references/download-and-analysis-stack.md)