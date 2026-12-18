#!/bin/bash
# Makes small JPEG previews of every image in captures/ into captures/thumbs/.
# The gallery grid shows these; the full image loads only when you tap one.
# Run:  ./make-thumbs.sh   (autopush.sh runs it for you)
cd "$(dirname "$0")/captures" || exit 1
mkdir -p thumbs
shopt -s nullglob nocaseglob
made=0
for f in *.png *.jpg *.jpeg *.gif *.webp; do
  t="thumbs/${f%.*}.jpg"
  if [ ! -f "$t" ] || [ "$f" -nt "$t" ]; then
    sips -Z 800 -s format jpeg -s formatOptions 75 "$f" --out "$t" >/dev/null 2>&1 && made=$((made+1))
  fi
done
# Remove previews whose original was deleted
for t in thumbs/*.jpg; do
  b="$(basename "${t%.jpg}")"
  ls "$b".* >/dev/null 2>&1 || rm "$t"
done
[ $made -gt 0 ] && echo "made $made thumbnail(s)"
exit 0
