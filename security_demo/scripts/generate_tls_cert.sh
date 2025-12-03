#!/usr/bin/env bash
set -euo pipefail
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"
if [[ -f .env ]]; then set -a; source .env; set +a; fi
TLS_DIR="${TLS_DIR:-$BASE_DIR/output/certs}"
mkdir -p "$TLS_DIR"
TLS_CN="${TLS_CN:-SmartVault-RTSPS}"; TLS_DAYS="${TLS_DAYS:-365}"; TLS_BITS="${TLS_BITS:-2048}"
echo "[Server] Generating self-signed TLS cert to $TLS_DIR (CN=$TLS_CN, days=$TLS_DAYS, bits=$TLS_BITS)"
openssl req -x509 -nodes -newkey rsa:"$TLS_BITS" -keyout "$TLS_DIR/server.key" -out "$TLS_DIR/server.crt" -days "$TLS_DAYS" -subj "/CN=$TLS_CN"
cat "$TLS_DIR/server.crt" "$TLS_DIR/server.key" > "$TLS_DIR/server.pem"
echo "[Server] Created: server.crt, server.key, server.pem"
