#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
if [[ -f .env ]]; then set -a; source .env; set +a; fi
RTSP_PORT="${RTSP_PORT:-8554}"
VIDEO_DEVICE="${VIDEO_DEVICE:-/dev/video0}"
echo "[Server] Starting UNENCRYPTED RTSP stream from $VIDEO_DEVICE on rtsp://0.0.0.0:${RTSP_PORT}/live.sdp"
exec ffmpeg -hide_banner -loglevel warning \
  -fflags nobuffer -f v4l2 -i "$VIDEO_DEVICE" \
  -c copy -f rtsp "rtsp://0.0.0.0:${RTSP_PORT}/live.sdp?listen=1"
