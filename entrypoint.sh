#!/bin/sh
# Generate the Xray config from env vars and run Xray.
# UUID: set in the Komuta console as an env var (required).
# PORT: set by the platform; defaults to 8080.
set -eu
PORT="${PORT:-8080}"
if [ -z "${UUID:-}" ]; then
  echo "error: UUID env var is not set" >&2
  exit 1
fi
mkdir -p /usr/local/etc/xray
cat > /usr/local/etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "$UUID", "flow": ""}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "/vless"}
      }
    }
  ],
  "outbounds": [{"protocol": "freedom"}]
}
EOF
exec /usr/local/bin/xray run -config /usr/local/etc/xray/config.json
