# Local AI Workstation

Ollama model collection and profile plan for an HP Victus 15-fa2701wm running Cutefish OS 1.0 / Debian 13, with Zsh as the interactive shell.

## Hardware target
- Intel Core i5-13420H
- NVIDIA RTX 4050 Laptop GPU, 6 GB VRAM
- 32 GB DDR4-3200 RAM (fixed)
- 512 GB SSD; approximately 400 GB available for AI workloads

## Quick start
```zsh
chmod +x scripts/install-models.sh
./scripts/install-models.sh
```
The installer is Bash (`#!/usr/bin/env bash`) but can be launched directly from Zsh. Do not `source` it.

## What it does
- Installs Ollama if missing using the official installer.
- If a systemd Ollama service exists, sets single-model loading defaults.
- Pulls the nine unique models used by the three profiles.
- Prints model inventory and basic hardware diagnostics.

It does not install Open WebUI or implement persistent conversation profiles. See `docs/PROFILES.md`.

## Runtime cautions
32 GB system RAM is the main constraint. The 6 GB GPU can only accelerate part of most large models. Expect CPU/RAM offload and slow inference. Start large models at 2K–4K context and test before increasing. Do not load multiple large models simultaneously.

Approximate full collection download: around 120 GB, depending on tags and quantizations. Keep additional disk space for updates.

The installer sets `OLLAMA_MAX_LOADED_MODELS=1`, `OLLAMA_NUM_PARALLEL=1`, and `OLLAMA_KEEP_ALIVE=5m`. It does not set a global context length or expose Ollama to the network.
