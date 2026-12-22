#!/usr/bin/env bash
set -Eeuo pipefail

readonly OLLAMA_API="http://127.0.0.1:11434"
readonly ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

printf '%s\n' '=== Project Loom health check ==='
if command -v ollama >/dev/null 2>&1; then
  ollama --version || true
else
  printf '%s\n' '[WARN] Ollama command not found.'
fi

if command -v curl >/dev/null 2>&1 && curl -fsS "$OLLAMA_API/api/tags" >/dev/null; then
  printf '%s\n' '[OK] Ollama API is responding.'
  ollama list || true
else
  printf '%s\n' '[FAIL] Ollama API is not responding at 127.0.0.1:11434.'
fi

if command -v docker >/dev/null 2>&1; then
  if docker compose -f "$ROOT_DIR/compose.yaml" ps; then :; else
    printf '%s\n' '[WARN] Docker Compose status could not be read.'
  fi
else
  printf '%s\n' '[WARN] Docker is not installed or not on PATH.'
fi

if command -v nvidia-smi >/dev/null 2>&1; then
  nvidia-smi --query-gpu=name,memory.total,memory.used --format=csv,noheader || true
else
  printf '%s\n' '[INFO] NVIDIA diagnostics unavailable; CPU inference may still work.'
fi

printf '%s\n' '=== End health check ==='
