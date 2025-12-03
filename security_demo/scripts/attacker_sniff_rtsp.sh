#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
mkdir -p output
if [[ -f .env ]]; then set -a; source .env; set +a; fi
IFACE="${IFACE:-}"
if [[ -z "${IFACE}" ]]; then echo "[Attacker] Set IFACE in security_demo/.env"; exit 1; fi
echo "[Attacker] Sniffing RTSP methods on iface $IFACE (writing to output/sniff_plain.txt)"
# Shows RTSP request methods in cleartext
exec tshark -i "$IFACE" -Y "rtsp" -T fields -e rtsp.request.method | tee output/sniff_plain.txt
