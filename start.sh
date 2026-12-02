#!/bin/sh
mkdir -p /var/run/tailscale /var/lib/tailscale
tailscaled --tun=userspace-networking --state=/var/lib/tailscale/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock &
sleep 3
tailscale --socket=/var/run/tailscale/tailscaled.sock up --hostname=4aac-dns &
exec /usr/bin/dotnet /opt/technitium/dns/DnsServerApp.dll /etc/dns
