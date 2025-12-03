#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
if [[ -f .env ]]; then set -a; source .env; set +a; fi
RTSP_PORT="${RTSP_PORT:-8554}"; RTSPS_PORT="${RTSPS_PORT:-322}"; TLS_DIR="${TLS_DIR:-$BASE_DIR/output/certs}"
CONF="$BASE_DIR/output/rtsps_stunnel.conf"
if ! command -v stunnel >/dev/null 2>&1; then
  echo "[Server] stunnel not found. Please install stunnel or use rtsp-simple-server/mediamtx instead."
  echo "Ubuntu: sudo apt-get install stunnel4"
  exit 1
fi
if [[ ! -f "$TLS_DIR/server.pem" ]]; then
  echo "[Server] Missing $TLS_DIR/server.pem. Run scripts/generate_tls_cert.sh first."
  exit 1
fi
mkdir -p "$BASE_DIR/output"
cat > "$CONF" <<EOF
foreground = yes
pid =

[rtsp-tls]
accept = ${RTSPS_PORT}
connect = 127.0.0.1:${RTSP_PORT}
cert = ${TLS_DIR}/server.pem
EOF

echo "[Server] Wrapping RTSP $RTSP_PORT -> RTSPS $RTSPS_PORT via stunnel (cert: $TLS_DIR/server.pem)"
echo "        Start/ensure RTSP is running first (scripts/start_rtsp_webcam.sh)"
exec stunnel "$CONF"
