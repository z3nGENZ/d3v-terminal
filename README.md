# D3V Chat Terminal — Workflow

Deva's interactive terminal into htch-runtime (Ubuntu 24.04.5), operated by Muse through chat.
This is the platform-supported way to use this VM's shell: no inbound connections, no tunnels, no exposed services.

## How it works
- A persistent **tmux session named `d3v`** holds the shell state (working directory, exported variables).
- Deva sends a command (or just describes the task) in chat.
- Muse writes the command to a file, runs it via `run.sh` inside the tmux session, and returns:
  - the **complete output** (stdout + stderr),
  - the **exact exit code**,
  - honestly — failures are reported as failures, never dressed up as success.
- Long-running work goes to background tmux windows or background processes and keeps running between messages; Muse reports status on request.
- Files can be created, edited, copied and downloaded through chat as usual.

## Conventions
- Default starting directory: `~/workspace` (persists across commands until changed).
- One command at a time in the main window; parallel work gets its own tmux window.
- Timeouts: commands default to 30s in the runner; longer work is backgrounded instead of killed.

## Safety rules (agreed)
- Muse asks BEFORE: destructive operations (`rm -rf`, overwriting important files), package removals,
  permission/ownership changes on system paths, and anything security-sensitive.
- No network tunnels, no exposed services, no changes to the D3V desktop (:99) or the RustDesk
  installation (installed, service masked) unless Deva explicitly asks for those specific things.
- Secrets are never printed back into chat.

## Environment (verified 2026-12-05)
- bash, tmux 3.4, Python 3.12.3, GCC/G++ 13.3, Node.js 24 + npm 10.9, Git 2.43, curl, jq, nano
- Desktop stack (separate, untouched by this workflow): Xvfb :99 + IceWM + x11vnc/noVNC on loopback only

## Files
- `run.sh` — the command runner (usage: `run.sh <cmd-file> [timeout]`)
- `last-output.txt` / `last-exit.txt` — most recent command's output and exit code
