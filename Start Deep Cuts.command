#!/bin/bash
# Double-click to play: serves the game on this Mac and opens it in your browser.
cd "$(dirname "$0")"
PORT=8765
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done
(sleep 1; open "http://localhost:$PORT/") &
echo "Deep Cuts is running at http://localhost:$PORT — close this window to stop."
python3 -m http.server $PORT --bind 127.0.0.1
