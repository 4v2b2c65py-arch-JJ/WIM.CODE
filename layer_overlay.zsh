#!/usr/bin/env zsh
set -o pipefail

LAYER_FILE="/Applications/interm/execute/manifest.m"
OVERLAY_FILE="/Applications/interm/execute/icon.pac"

[[ -f "$LAYER_FILE" ]] || { echo "LAYER MISSING: $LAYER_FILE"; exit 1; }

echo "=== NEXT LAYER INPUT ==="
cat "$LAYER_FILE"

echo ""
echo "=== OVERLAYER (imported fixed syntax path) ==="
[[ -f "$OVERLAY_FILE" ]] && cat "$OVERLAY_FILE" || echo "(no overlay file)"

echo ""
echo "=== COMPOSITE RESULT ==="
while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  case "$line" in
    *pointer:*)    echo "[LAYER] resolve pointer -> $line" ;;
    *generate:*)   echo "[LAYER] emit icon -> $line" ;;
    *print*)       echo "[OVERLAY] print -> $line" ;;
    *shape:*)      echo "[OVERLAY] shape bind -> $line" ;;
    *Form:*)       echo "[OVERLAY] form blend -> $line" ;;
    *3D:*)         echo "[OVERLAY] 3D icon -> $line" ;;
    *export:*)     echo "[OVERLAY] export at -> $line" ;;
    *seal:*)       echo "[OVERLAY] seal -> $line" ;;
    *await*)       echo "[OVERLAY] await -> $line" ;;
    *return:*)     echo "[LAYER] return pull -> $line" ;;
    *https://*)    echo "[OVERLAY] path target -> $line" ;;
    *)             echo "[PASS] $line" ;;
  esac
done < "$LAYER_FILE"

echo ""
echo "=== LAYER COMPLETE ==="
