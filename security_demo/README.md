# Security Demo: Intercepting vs Securing CCTV Live Streams

This module demonstrates how an attacker on the same LAN can view/sniff an UNENCRYPTED RTSP live feed from the CCTV server, and how switching to SECURE streaming (SRT with passphrase or RTSPS/TLS) prevents this attack. It does not modify the dashboard UI or face recognition logic.

Two machines on the same Wi‑Fi/LAN:
- Laptop 1 (CCTV Server): streams the webcam and runs the existing dashboard.
- Laptop 2 (Attacker): tries to play the stream and sniff packets.

Requirements (install as needed):
- ffmpeg/ffplay (both laptops)
- tshark/Wireshark (attacker laptop)
- stunnel (for RTSPS/TLS on server) OR rtsp-simple-server/mediamtx if you prefer
- VLC is optional (attacker viewing)

## Quick Start
1) Copy the env template and adjust values (both laptops set their own as needed):
   cp security_demo/.env.example security_demo/.env

2) Vulnerable RTSP mode (Laptop 1):
   - Linux: security_demo/scripts/start_rtsp_webcam.sh
   - Windows: security_demo/scripts/start_rtsp_webcam.ps1

3) Attacker (Laptop 2):
   - View: security_demo/scripts/attacker_view_rtsp.sh or .ps1
   - Sniff: security_demo/scripts/attacker_sniff_rtsp.sh or .ps1
   - Expect: SUCCESS viewing, sniff shows RTSP methods in clear text.

4) Secure modes (Laptop 1):
   - SRT (encrypted): security_demo/scripts/start_srt_encrypted.sh or .ps1
   - RTSPS/TLS: security_demo/scripts/generate_tls_cert.sh, then security_demo/scripts/start_rtsps_secure.sh

5) Verify encryption (Laptop 2):
   - security_demo/scripts/verify_encrypted_capture.sh
   - Expect: Attacker fails to view (no passphrase/cert), sniff shows encrypted/unreadable data.

## Ports and Addresses
- RTSP: default 8554  → rtsp://<server-ip>:8554/live.sdp
- SRT:  default 9000 → srt://<server-ip>:9000
- RTSPS: default 322 → rtsps://<server-ip>:322/live.sdp

Configure these in security_demo/.env as needed. Ensure both laptops are on the same LAN.

## Notes
- Linux capture device defaults to /dev/video0.
- Windows uses DirectShow; set DSHOW_DEVICE in .env to your camera name.
- For Wireshark/tshark interface name, set IFACE in .env.
- For RTSPS, install stunnel or use rtsp-simple-server/mediamtx.
- This module is isolated and does not change the dashboard or face recognition.
