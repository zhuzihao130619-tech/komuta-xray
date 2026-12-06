# Komuta Xray (VLESS + WS) — built from source
# Komuta's security scan blocks the prebuilt Xray 26.11.9 binary because it
# embeds pion/dtls v3.1.5 (CVE-2026-135388 / CVE-2026-135389, fixed in
# 3.1.13/3.1.14). Xray's latest release still ships v3.1.5, so there is no
# newer binary to upgrade to — building from source with a replace directive
# pins pion/dtls to the fixed v3.1.16 instead.
# NOTE: go mod tidy is required after the replace — the replace changes the
# module graph and go.sum is missing entries (e.g. pion/stun) without it.
# The gateway terminates TLS; the container serves plain WebSocket.
# UUID comes from the $UUID env var set in the Komuta console (never committed).
FROM golang:1.27-alpine AS build

RUN apk add --no-cache git ca-certificates \
  && git clone --depth 1 --branch v26.11.9 https://github.com/XTLS/Xray-core.git /src

WORKDIR /src
RUN go mod edit -replace github.com/pion/dtls/v3=github.com/pion/dtls/v3@v3.1.16 \
  && go mod tidy \
  && CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o /xray ./main

FROM alpine:latest
RUN apk add --no-cache ca-certificates
COPY --from=build /xray /usr/local/bin/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh /usr/local/bin/xray

EXPOSE 8080
CMD ["/entrypoint.sh"]
