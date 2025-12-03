#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
mkdir -p output
if [[ -f .env ]]; then set -a; source .env; set +a; fi
IFACE="${IFACE:-}"; SRT_PORT="${SRT_PORT:-9000}"; RTSPS_PORT="${RTSPS_PORT:-322}"; DURATION="${CAPTURE_DURATION:-10}"
if [[ -z "$IFACE" ]]; then echo "[Verify] Set IFACE in security_demo/.env"; exit 1; fi

# Capture SRT (encrypted UDP)
echo "[Verify] Capturing SRT (udp.port==$SRT_PORT) for ${DURATION}s on iface $IFACE"
tshark -i "$IFACE" -a duration:"$DURATION" -f "udp port $SRT_PORT" -w output/srt_capture.pcapng >/dev/null 2>&1 || true
SRT_RTSP_LINES=$(tshark -r output/srt_capture.pcapng -Y rtsp -T fields -e rtsp.request.method 2>/dev/null | wc -l | tr -d ' ')
if [[ "${SRT_RTSP_LINES}" == "0" ]]; then echo "[Verify] OK: No RTSP methods found in SRT capture (encrypted)."; else echo "[Verify] WARN: Found RTSP-like lines in SRT capture."; fi

# Capture RTSPS (TLS)
echo "[Verify] Capturing RTSPS (tls && tcp.port==$RTSPS_PORT) for ${DURATION}s on iface $IFACE"
tshark -i "$IFACE" -a duration:"$DURATION" -Y "tls && tcp.port == $RTSPS_PORT" -w output/rtsps_capture.pcapng >/dev/null 2>&1 || true
TLS_PKTS=$(tshark -r output/rtsps_capture.pcapng -Y tls -T fields -e frame.number 2>/dev/null | wc -l | tr -d ' ')
if [[ "${TLS_PKTS}" != "0" ]]; then echo "[Verify] OK: TLS packets present for RTSPS (payload encrypted)."; else echo "[Verify] WARN: No TLS packets found on expected RTSPS port."; fi

echo "[Verify] Outputs: output/srt_capture.pcapng, output/rtsps_capture.pcapng"
