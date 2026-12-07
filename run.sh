#!/bin/bash
# D3V Chat Terminal — command runner
# Executes a command file inside the persistent tmux session "d3v" so that
# working directory and exported variables persist between commands.
# Usage: run.sh <cmd-file> [timeout_seconds]
SESSION=d3v
DIR="$HOME/workspace/d3v-terminal"
CMD_FILE="$1"
TIMEOUT="${2:-30}"
OUT="$DIR/last-output.txt"
EXITF="$DIR/last-exit.txt"
rm -f "$OUT" "$EXITF"
tmux has-session -t "$SESSION" 2>/dev/null || tmux new-session -d -s "$SESSION" -c "$HOME/workspace"
tmux send-keys -t "$SESSION:0" "source $CMD_FILE > $OUT 2>&1; echo \$? > $EXITF" Enter
for i in $(seq 1 $((TIMEOUT * 2))); do
  [ -f "$EXITF" ] && break
  sleep 0.5
done
if [ -f "$EXITF" ]; then
  echo "exit=$(cat "$EXITF")"
else
  echo "exit=TIMEOUT (command still running in tmux session '$SESSION' — check with: tmux capture-pane)"
fi
echo "--- output ---"
cat "$OUT" 2>/dev/null
