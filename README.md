# komuta-xray

Xray (VLESS + WebSocket) for Komuta's free tier. Komuta's gateway
terminates TLS, so the container serves plain WS on `$PORT`.

## Setup

1. Set the `UUID` env var in the Komuta console (a VLESS client UUID).
2. Deploy from this repo. Komuta detects the Dockerfile and builds it.
3. The service gets an HTTPS address, e.g.
   `https://<service>.komuta.app` (exact domain from the console).

## Client (FlClash / v2rayNG)

```
vless://<UUID>@<service-domain>:443?encryption=none&security=tls&sni=<service-domain>&type=ws&path=%2Fvless#komuta
```

No secrets are stored in this repo. The UUID lives only in the
Komuta console env vars.
