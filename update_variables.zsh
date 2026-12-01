#!/usr/bin/env zsh
set -o pipefail

EXEC_DIR="/Applications/interm/execute"
ICON="icon.jpg"

setopt nullglob dotglob

for f in "$EXEC_DIR"/*(N); do
  name="${f:t}"
  [[ "$name" == "run_all.zsh" || "$name" == "layer_overlay.zsh" || "$name" == "update_variables.zsh" || "$name" == "icon.jpg" ]] && continue
  [[ -f "$f" ]] || continue

  tmp="$f.tmp"
  order=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    if [[ "$line" == *['=':]* ]]; then
      order=$((order + 1))
      echo "v${order}=${ICON} > ${line}"
    else
      echo "$line"
    fi
  done < "$f" > "$tmp"
  mv "$tmp" "$f"
done

echo "All variables updated by order, anchored to $ICON"
