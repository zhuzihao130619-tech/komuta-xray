# Komuta Xray (VLESS + WS)
# Runs Xray behind Komuta's HTTPS gateway: the gateway terminates TLS,
# the container serves plain WebSocket. UUID comes from the $UUID env var
# set in the Komuta console (never committed to this repo).
FROM alpine:latest

RUN apk add --no-cache curl unzip ca-certificates \
  && curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip \
  && unzip -o /tmp/xray.zip -d /usr/local/bin/ \
  && chmod +x /usr/local/bin/xray \
  && rm -f /tmp/xray.zip

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
CMD ["/entrypoint.sh"]
