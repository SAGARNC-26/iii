# Attack Flow (Unencrypted RTSP)

- Laptop 1 starts webcam stream in RTSP (unencrypted)
- Laptop 2 plays the live stream using ffplay/VLC → SUCCESS
- Laptop 2 runs tshark with filter `rtsp` → readable RTSP request methods and session, proving interception

Commands:
- Server: scripts/start_rtsp_webcam.sh (Linux) or .ps1 (Windows)
- Attacker: scripts/attacker_view_rtsp.* and scripts/attacker_sniff_rtsp.*
