#!/usr/bin/env bash
set -euo pipefail

# Helper CLI for inspecting public social media pages, downloading Reels/Shorts/videos/carousels,
# and extracting storyboard frames for AI analysis.

usage() {
  cat <<'EOF'
Usage:
  social_media_fetch.sh info <url>
  social_media_fetch.sh inspect-list <channel_or_playlist_url> [limit=15]
  social_media_fetch.sh video <url> [output_dir=./downloads]
  social_media_fetch.sh audio <url> [output_dir=./downloads]
  social_media_fetch.sh subs <url> [output_dir=./downloads]
  social_media_fetch.sh gallery <url> [output_dir=./downloads]
  social_media_fetch.sh frames <local_video.mp4> <output_strip.jpg> [fps=1]
EOF
}

if [ "$#" -lt 2 ]; then
  usage
  exit 1
fi

cmd="$1"
shift

require_bin() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Error: '$1' is not installed on PATH." >&2
    exit 2
  fi
}

case "$cmd" in
  info)
    require_bin yt-dlp
    yt-dlp --dump-single-json --no-warnings "$1"
    ;;
  inspect-list)
    require_bin yt-dlp
    url="$1"; limit="${2:-15}"
    yt-dlp --flat-playlist --playlist-end "$limit" --print "%(id)s | %(title)s | %(duration_string)s | %(view_count)s | %(webpage_url)s" "$url"
    ;;
  video)
    require_bin yt-dlp
    url="$1"; out="${2:-./downloads}"
    mkdir -p "$out"
    yt-dlp -f "bv*+ba/b" --merge-output-format mp4 -o "$out/%(uploader|unknown)s - %(title).80s [%(id)s].%(ext)s" "$url"
    ;;
  audio)
    require_bin yt-dlp
    url="$1"; out="${2:-./downloads}"
    mkdir -p "$out"
    yt-dlp -x --audio-format mp3 --audio-quality 0 -o "$out/%(uploader|unknown)s - %(title).80s [%(id)s].%(ext)s" "$url"
    ;;
  subs)
    require_bin yt-dlp
    url="$1"; out="${2:-./downloads}"
    mkdir -p "$out"
    yt-dlp --skip-download --write-subs --write-auto-subs --sub-lang "en,hi" --convert-subs srt -o "$out/%(title).80s [%(id)s].%(ext)s" "$url"
    ;;
  gallery)
    require_bin gallery-dl
    url="$1"; out="${2:-./downloads}"
    mkdir -p "$out"
    gallery-dl -d "$out" "$url"
    ;;
  frames)
    require_bin ffmpeg
    [ "$#" -ge 2 ] || { usage; exit 1; }
    in="$1"; out="$2"; fps="${3:-1}"
    ffmpeg -y -i "$in" -vf "fps=${fps},scale=360:-1,tile=6x4" -frames:v 1 "$out"
    ;;
  *)
    usage
    exit 1
    ;;
esac
