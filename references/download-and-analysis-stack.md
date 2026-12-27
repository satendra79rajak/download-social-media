# Social Media Viewing, Downloading & Analysis Stack (100% Free & Open Source)

Verified open-source CLI tools, self-hosted APIs, and MCP servers for viewing public pages, downloading media, and analyzing content across **YouTube, Instagram, Facebook, TikTok, X, and Reddit**.

---

## 1. Core Multi-Platform Downloaders & Page Inspectors

| Tool | Repo / Source | License | Platforms & Capabilities |
| :--- | :--- | :--- | :--- |
| **yt-dlp** | https://github.com/yt-dlp/yt-dlp | Unlicense | **1,500+ sites:** YouTube (videos, Shorts, channels, playlists, live), Instagram (Reels/posts), Facebook (Reels, Watch, pages), TikTok, X, Reddit. Extracts metadata JSON, subtitles, audio, and video. |
| **gallery-dl** | https://github.com/mikf/gallery-dl | GPL-2.0 | Downloads **image galleries, carousels, profiles, and collections** across Instagram, X, Reddit, Pinterest, etc. |
| **Instaloader** | https://github.com/instaloader/instaloader | MIT | Dedicated **Instagram** CLI: public profiles, Reels, carousels, captions, hashtags, comments, and structured JSON metadata. |
| **Cobalt** | https://github.com/imputnet/cobalt | AGPL-3.0 | Self-hostable media saver (Web UI + API) supporting YouTube, Instagram, Facebook, TikTok, X, Reddit with zero ads/trackers. |
| **Facebook Video Download API** | https://github.com/sh13y/Facebook-Video-Download-API | Open Source | FastAPI + Docker service for `facebook.com/reel/...` and Facebook Watch videos. |

---

## 2. AI Video Viewing & Analysis MCP Servers

| MCP Server | Repo | What It Does |
| :--- | :--- | :--- |
| **MCP Video Analyzer** | https://github.com/guimatheus92/mcp-video-analyzer | Combines `yt-dlp` + Whisper transcripts + key frames + OCR + metadata across YouTube, Instagram, Facebook, TikTok, X, Loom, Vimeo. Pairs with `social-knowledge-base` to archive & RAG-query an entire IG account. |
| **WatchReel** | https://github.com/chevgan/watchreel | Local video-analysis MCP with high-accuracy on-screen OCR (`--ocr`), fast-flash frame capture (0.08–0.5s), and zero hallucinated speech on silent/music Reels. |
| **ClaudeTube** | https://github.com/thoughtpunch/claudetube | 59-tool MCP server (`yt-dlp` + `faster-whisper` + on-demand frame extraction) for 1,500+ video sites. |
| **yt-dlp MCP** | https://github.com/kevinwatt/yt-dlp-mcp · https://github.com/manshaaazar/yt-dlp-mcp | Download video/audio, fetch transcripts, search YouTube, and sync playlists directly from any MCP client. |
| **Video URL Analyzer MCP** | https://github.com/u2n4/video-url-analyzer-mcp | Inspects YouTube, TikTok, and Instagram URLs using `yt-dlp -g` stream URLs + FFmpeg frame extraction without full downloads. |
| **Video Transcriber MCP** | https://github.com/nhatvu148/video-transcriber-mcp | Downloads audio from 1,000+ platforms via `yt-dlp` and transcribes with Whisper. |
| **YT Transcript MCP** | https://github.com/dprothero/yt-transcript-mcp | Lightweight stdio MCP that extracts YouTube `.vtt` auto-subtitles cleanly. |

---

## 3. Quick Installation (Local / Docker)

```bash
# Python CLI tools (PyPI)
pip install -U yt-dlp instaloader gallery-dl

# System requirement for merging 1080p/4K streams & frame extraction
# Ubuntu/Debian: sudo apt-get install -y ffmpeg
# Windows:       winget install Gyan.FFmpeg
# macOS:         brew install ffmpeg
```

### Example MCP Config (`mcp-video-analyzer` / `yt-dlp-mcp`)
```json
{
  "mcpServers": {
    "video-analyzer": {
      "command": "uvx",
      "args": ["mcp-video-analyzer"]
    },
    "yt-dlp": {
      "command": "npx",
      "args": ["-y", "@kevinwatt/yt-dlp-mcp"]
    }
  }
}
```
