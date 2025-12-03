#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
if [[ -f .env ]]; then set -a; source .env; set +a; fi
SERVER_IP="${SERVER_IP:-}"; RTSP_PORT="${RTSP_PORT:-8554}"
if [[ -z "${SERVER_IP}" ]]; then
  echo "[Attacker] Please set SERVER_IP in security_demo/.env or pass as env var."
  exit 1
fi
echo "[Attacker] Opening live view: rtsp://${SERVER_IP}:${RTSP_PORT}/live.sdp"
exec ffplay -fflags nobuffer -rtsp_transport tcp "rtsp://${SERVER_IP}:${RTSP_PORT}/live.sdp"
