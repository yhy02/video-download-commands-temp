#!/usr/bin/env bash
# Ubuntu 击剑 YouTube 1080p 单条下载（需代理 7897）
# 用法: bash ubuntu-youtube-1080p.sh 'https://www.youtube.com/watch?v=...'
# 可选: OUT_DIR=... PROXY=http://127.0.0.1:7897 bash ubuntu-youtube-1080p.sh URL

set -euo pipefail

URL="${1:-}"
PROXY="${PROXY:-http://127.0.0.1:7897}"
OUT_DIR="${OUT_DIR:-/media/yhy/新加卷1/Fencing_Source_Videos/Fencing_Source_Videos/Fencing_Source_Videos/Competition_比赛视频}"
YTDLP="${YTDLP:-/home/yhy/.local/bin/yt-dlp}"

[[ -n "$URL" ]] || { echo "用法: bash $0 'YouTube URL'"; exit 1; }
mkdir -p "$OUT_DIR"

"$YTDLP" --proxy "$PROXY" \
  --extractor-args "youtube:player_client=tv_embedded" \
  --retries 10 --fragment-retries 20 --concurrent-fragments 4 \
  -f "bestvideo[height<=1080][vcodec^=avc1]+bestaudio[acodec^=mp4a]/bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/bestvideo[height<=1080]+bestaudio/best" \
  --merge-output-format mp4 \
  --postprocessor-args "ffmpeg:-c:v libx264 -preset fast -crf 20 -c:a aac -b:a 192k -movflags +faststart" \
  -o "${OUT_DIR}/%(title)s [%(id)s].%(ext)s" \
  "$URL"

echo "完成 → $OUT_DIR"
