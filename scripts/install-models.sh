#!/usr/bin/env bash
set -Eeuo pipefail

# Bash installer; safe to launch directly from Zsh.

readonly OLLAMA_API="http://127.0.0.1:11434"
readonly SERVICE_NAME="ollama.service"

MODELS=(
  "gemma4:26b"
  "gpt-oss:20b"
  "llama3.1:8b"
  "glm-ocr:latest"
  "nomic-embed-text:latest"
  "glm-4.7-flash"
  "qwen3.6:35b-a3b"
  "gemma4:31b"
  "qwen3.6:27b"
  "qwen3:8b"
)
FAILED=()

log()  { printf '\n[%s] %s\n' "$(date '+%F %T')" "$*"; }
warn() { printf '\n[WARNING] %s\n' "$*" >&2; }
die()  { printf '\n[ERROR] %s\n' "$*" >&2; exit 1; }

if [[ "$EUID" -eq 0 ]]; then SUDO=(); else
  command -v sudo >/dev/null 2>&1 || die "sudo is required."
  SUDO=(sudo)
fi

command -v curl >/dev/null 2>&1 || die "curl is required: sudo apt install curl"

if ! command -v ollama >/dev/null 2>&1; then
  log "Installing Ollama using the official installer."
  curl -fsSL https://ollama.com/install.sh -o /tmp/ollama-install.sh
  "${SUDO[@]}" sh /tmp/ollama-install.sh
  rm -f /tmp/ollama-install.sh
else
  log "Ollama is already installed: $(ollama --version 2>/dev/null || true)"
fi

if command -v systemctl >/dev/null 2>&1 && "${SUDO[@]}" systemctl cat "$SERVICE_NAME" >/dev/null 2>&1; then
  log "Applying conservative service defaults."
  DROPIN_DIR="/etc/systemd/system/${SERVICE_NAME}.d"
  "${SUDO[@]}" mkdir -p "$DROPIN_DIR"
  "${SUDO[@]}" tee "$DROPIN_DIR/override.conf" >/dev/null <<'EOF'
[Service]
Environment="OLLAMA_MAX_LOADED_MODELS=1"
Environment="OLLAMA_NUM_PARALLEL=1"
Environment="OLLAMA_KEEP_ALIVE=5m"
EOF
  "${SUDO[@]}" systemctl daemon-reload
  "${SUDO[@]}" systemctl enable --now "$SERVICE_NAME"
  "${SUDO[@]}" systemctl restart "$SERVICE_NAME"
else
  warn "No systemd-managed Ollama service found. If needed, start `ollama serve` in another terminal."
fi

log "Waiting for Ollama API."
ready=0
for _ in $(seq 1 40); do
  if curl -fsS "$OLLAMA_API/api/tags" >/dev/null 2>&1; then ready=1; break; fi
  sleep 2
done
[[ "$ready" -eq 1 ]] || die "Ollama API unavailable at $OLLAMA_API. Start Ollama and rerun."

log "Pulling models sequentially; allow substantial time and disk space."
for model in "${MODELS[@]}"; do
  log "Pulling $model"
  if ollama pull "$model"; then log "Pulled $model"; else
    warn "Pull failed: $model"
    FAILED+=("$model")
  fi
done

log "Installed models"
ollama list || true
log "Running models"
ollama ps || true
if command -v nvidia-smi >/dev/null 2>&1; then nvidia-smi || true; fi
free -h || true

if ((${#FAILED[@]})); then
  warn "Failed model pulls:"
  printf ' - %s\n' "${FAILED[@]}"
  exit 2
fi
log "All requested model pulls completed."
