FROM alpine:3.22
LABEL org.opencontainers.image.title="hetzner_ddns"
LABEL org.opencontainers.image.description="Docker-only fork of filiparag/hetzner_ddns"
LABEL org.opencontainers.image.source="https://github.com/acet/hetzner_ddns"
LABEL org.opencontainers.image.licenses="BSD-2-Clause"
LABEL org.opencontainers.image.authors="acet (https://github.com/acet)"
RUN apk add --no-cache curl jq && \
    addgroup -S ddns && adduser -S -G ddns -H -D ddns
COPY LICENSE /LICENSE
COPY --chmod=755 hetzner_ddns.sh /usr/bin/hetzner_ddns
USER ddns
HEALTHCHECK --interval=2m --timeout=10s --start-period=30s --retries=3 \
    CMD pgrep -x hetzner_ddns >/dev/null && \
        curl -fsS --max-time 5 -o /dev/null https://ip.hetzner.com/ || exit 1
ENTRYPOINT ["hetzner_ddns", "-V", "-c", "/etc/hetzner_ddns.json"]