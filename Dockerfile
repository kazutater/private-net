FROM technitium/dns-server:latest

RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://tailscale.com | sh && \
    rm -rf /var/lib/apt/lists/*

COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
