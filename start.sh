#!/bin/sh
mkdir -p /var/run/tailscale /data/tailscale /data/mail
tailscaled --tun=userspace-networking --state=/data/tailscale/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock &
sleep 3
tailscale --socket=/var/run/tailscale/tailscaled.sock up --authkey="$TS_AUTHKEY" --hostname=4aac-core &
maddy -config /app/maddy.conf run &
caddy run --config /app/Caddyfile
