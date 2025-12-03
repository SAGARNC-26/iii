#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
if [[ -f .env ]]; then set -a; source .env; set +a; fi
SRT_PORT="${SRT_PORT:-9000}"; SRT_PASS="${SRT_PASS:-ChangeMeStrong16}"; VIDEO_DEVICE="${VIDEO_DEVICE:-/dev/video0}"
echo "[Server] Starting SRT (ENCRYPTED) on srt://0.0.0.0:${SRT_PORT} with passphrase"
exec ffmpeg -hide_banner -loglevel warning \
  -fflags nobuffer -f v4l2 -i "$VIDEO_DEVICE" \
  -f mpegts "srt://0.0.0.0:${SRT_PORT}?listen=1&passphrase=${SRT_PASS}"
