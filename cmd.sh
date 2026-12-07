echo "=== CAPABILITIES ==="
grep '^Cap' /proc/self/status
command -v capsh && capsh --print

echo "=== EXISTING TAILSCALE SERVICES ==="
systemctl list-unit-files | grep -i tailscale
systemctl status tailscaled --no-pager 2>&1 | head -25
pgrep -af 'tailscaled|tailscale'

echo "=== ROUTING ==="
ip route
ip -6 route

echo "=== OUTBOUND INTERNET ==="
curl -I --connect-timeout 8 https://login.tailscale.com 2>&1 | head -12

echo "=== EXISTING CLIENT FILES ==="
ls -lah /opt/hatch/bin/
