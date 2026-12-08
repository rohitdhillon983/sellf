#!/bin/bash
# Downloads all media used by index.html into ./assets/ (mirrors the original paths).
cd "$(dirname "$0")" || exit 1
BASE="https://www.amboras.com/"
ok=0; fail=0
while read -r p; do
  [ -z "$p" ] && continue
  if curl -fsSL --create-dirs -o "assets/$p" "$BASE$p"; then ok=$((ok+1)); else echo "FAILED: $p"; fail=$((fail+1)); fi
done < assets.txt
echo "downloaded: $ok  failed: $fail"
