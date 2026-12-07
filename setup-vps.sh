#!/bin/bash
# D3V VPS Setup — run this ON YOUR OWN VPS (Ubuntu 24.04) as root or with sudo.
# After it finishes, from your Android phone (Termux):
#   ssh <your-user>@<YOUR_VPS_IP>
#   tmux attach -t d3v
# That gives you a REAL direct interactive terminal — no AI in between.
set -e
export DEBIAN_FRONTEND=noninteractive

echo "==> Installing terminal toolchain..."
apt-get update -qq
apt-get install -y -qq tmux git python3 python3-pip gcc g++ nodejs npm nano curl jq htop

echo "==> Creating persistent tmux session 'd3v' (if not already there)..."
tmux has-session -t d3v 2>/dev/null || tmux new-session -d -s d3v

echo "==> Making 'd3v' auto-attach on every SSH login (adds one line to ~/.bashrc)..."
grep -qxF 'command -v tmux >/dev/null && [ -z "$TMUX" ] && tmux attach -t d3v' ~/.bashrc || \
  echo 'command -v tmux >/dev/null && [ -z "$TMUX" ] && tmux attach -t d3v' >> ~/.bashrc

echo ""
echo "DONE. Now from Termux on your phone:"
echo "  ssh $(whoami)@<YOUR_VPS_IP>"
echo "  tmux attach -t d3v"
echo ""
echo "Tip: detach without closing anything: Ctrl+B, then D. Everything keeps running."
