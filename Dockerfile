FROM debian:stable-slim

LABEL org.opencontainers.image.title="mergerfs mount"
LABEL org.opencontainers.image.source="https://github.com/ErAzOr2k/docker-mergerfs-mount"

ENV OPTIONS="defaults,sync_read,allow_other,category.action=all,category.create=ff"
ENV FILESYSTEMS=

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    fuse3 \
    mergerfs \
  && rm -rf /var/lib/apt/lists/*

COPY start.sh /
RUN chmod +x /start.sh

CMD ["/start.sh"]
