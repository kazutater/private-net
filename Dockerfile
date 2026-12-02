FROM ubuntu:22.04

RUN apt-get update && apt-get install -y curl tar zstd ca-certificates && \
    curl -fsSL https://tailscale.com | sh && \
    curl -fsSL "https://github.com" | tar -xz -C /usr/local/bin caddy && \
    curl -fsSL "https://github.com" -o /tmp/maddy.tar.zst && \
    tar --use-compress-program=unzstd -xf /tmp/maddy.tar.zst -C /tmp && \
    mv /tmp/maddy-*/maddy /usr/local/bin/maddy && \
    rm -rf /var/lib/apt/lists/* /tmp/*

WORKDIR /app
COPY Caddyfile maddy.conf start.sh ./
RUN chmod +x start.sh

CMD ["./start.sh"]
