#!/usr/bin/env zsh
set -o pipefail

EXEC_DIR="$(cd "$(dirname "${(%):-%x}")/execute" && pwd)"
cd "$EXEC_DIR"

log() { printf '[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }

run_file() {
  local f="$1"
  [[ -f "$f" ]] || { log "SKIP (not a file): $f"; return 0; }
  log "RUN: $f"
  local ext="${f:e}"
  local code=0
  case "$ext" in
    sh)   zsh "$f" ; code=$? ;;
    js)   if command -v node >/dev/null 2>&1; then node "$f"; code=$?; else log "  node not available"; code=1; fi ;;
    c)    if command -v gcc >/dev/null 2>&1; then
            local out="/tmp/${f:t:r}"
            gcc -o "$out" "$f" && "$out"; code=$?
          else log "  gcc not available"; code=1; fi ;;
    ts)   if command -v npx >/dev/null 2>&1; then npx ts-node "$f"; code=$?; else log "  npx not available"; code=1; fi ;;
    *)    log "  no executor for extension '$ext'; contents:"; cat "$f"; code=0 ;;
  esac
  log "DONE: $f (exit $code)"
}

setopt nullglob dotglob
for f in "$EXEC_DIR"/*(N); do
  [[ "$f:t" == "run_all.zsh" ]] && continue
  run_file "$f"
done

log "All files processed."
