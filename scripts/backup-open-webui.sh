#!/usr/bin/env bash
set -Eeuo pipefail

readonly ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
readonly VOLUME="project-loom-open-webui"
readonly SERVICE="open-webui"
readonly TIMESTAMP="$(date '+%Y%m%d-%H%M%S')"
readonly BACKUP_DIR="${BACKUP_DIR:-$ROOT_DIR/backups}"
readonly ARCHIVE="$BACKUP_DIR/project-loom-open-webui-$TIMESTAMP.tar.gz"

command -v docker >/dev/null 2>&1 || { echo '[ERROR] Docker is required.' >&2; exit 1; }
mkdir -p "$BACKUP_DIR"

was_running=0
if docker compose -f "$ROOT_DIR/compose.yaml" ps --status running --services | grep -Fxq "$SERVICE"; then
  was_running=1
  docker compose -f "$ROOT_DIR/compose.yaml" stop "$SERVICE"
fi

restart_service() {
  if [[ "$was_running" -eq 1 ]]; then
    docker compose -f "$ROOT_DIR/compose.yaml" start "$SERVICE" >/dev/null || true
  fi
}
trap restart_service EXIT

if ! docker volume inspect "$VOLUME" >/dev/null 2>&1; then
  echo "[ERROR] Volume '$VOLUME' does not exist. Start Open WebUI once before backing it up." >&2
  exit 1
fi

docker run --rm \
  -v "$VOLUME:/source:ro" \
  -v "$BACKUP_DIR:/backup" \
  alpine:3.20 \
  sh -c "tar -czf '/backup/$(basename "$ARCHIVE")' -C /source ."

printf '[OK] Backup created: %s\n' "$ARCHIVE"
echo '[NOTE] This archive contains Open WebUI data, not Ollama model weights.'
