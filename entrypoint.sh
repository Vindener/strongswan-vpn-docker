#!/bin/bash
set -e

echo "=========================================="
echo "  strongSwan VPN (Debian Bookworm)"
echo "=========================================="
echo "  IKEv2 | AES-256 | SHA-512 | ECP-521"
echo "  Public IP: 13.53.133.32"
echo "=========================================="

# IP forwarding
echo 1 > /proc/sys/net/ipv4/ip_forward 2>/dev/null || true

# iptables
iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE 2>/dev/null || true
iptables -A INPUT -p udp --dport 500 -j ACCEPT 2>/dev/null || true
iptables -A INPUT -p udp --dport 4500 -j ACCEPT 2>/dev/null || true
iptables -A INPUT -p esp -j ACCEPT 2>/dev/null || true

echo "Starting strongSwan..."
exec ipsec start --nofork
