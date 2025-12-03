# Defense Flow (SRT / RTSPS)

- Laptop 1 switches to SRT (with passphrase) or RTSPS (TLS)
- Laptop 2 tries to view without the secret/cert → FAILS
- Laptop 2 sniffs traffic → only encrypted (SRT over UDP or TLS frames), payload unreadable
- Dashboard and face recognition on Laptop 1 continue to operate normally

Commands:
- SRT: scripts/start_srt_encrypted.*
- RTSPS: scripts/generate_tls_cert.sh then scripts/start_rtsps_secure.sh
- Verify: scripts/verify_encrypted_capture.sh
