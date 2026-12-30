#!/bin/sh
set -eu
find "$SCENES_DIR" -type f -name '*.nfo' -exec grep -lE '<uniqueid type="tmdb"[^>]*>0</uniqueid>' {} + | while IFS= read -r nfo; do
  id=$(basename "$nfo" | grep -oE '[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}' | tail -n 1) || true
  if [ -z "$id" ]; then
    echo "skipped, no StashDB ID in filename: $nfo"
    continue
  fi
  sed -i \
    -e "s|<id>0</id>|<id>$id</id>|" \
    -e "s|<uniqueid type=\"tmdb\"[^>]*>0</uniqueid>|<uniqueid type=\"stashdb\" default=\"true\">$id</uniqueid>|" \
    "$nfo"
  echo "fixed: $nfo"
done
