#!/bin/bash
# Watches the captures folder and pushes new images to GitHub automatically.
# Run from this folder:  ./autopush.sh   (Ctrl+C to stop)
cd "$(dirname "$0")"
echo "Watching captures/ for new images… (Ctrl+C to stop)"
while true; do
  if [ -n "$(git status --porcelain -- captures)" ]; then
    sleep 2   # let any file finish writing
    ./make-thumbs.sh
    git add -A captures
    git commit -q -m "Add captures $(date '+%Y-%m-%d %H:%M:%S')"
    git push -q && echo "$(date '+%H:%M:%S') pushed new captures"
  fi
  sleep 5
done
