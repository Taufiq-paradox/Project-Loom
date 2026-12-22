# Local AI Workstation

A local AI environment built around Ollama, with a curated model collection and three task-focused model profiles.

## System requirements

These are general planning guidelines for running this model collection. Actual performance depends on model quantization, context length, operating-system overhead, and GPU offloading.

### Minimum requirements

| Component | Minimum |
|---|---|
| CPU | Modern 6-core x86-64 processor with AVX2 support |
| RAM | 32 GB |
| GPU | NVIDIA GPU with 6 GB VRAM, or CPU-only inference |
| Storage | 250 GB free SSD space |
| OS | 64-bit Linux; Debian 12/13 or compatible distribution |
| Network | Broadband connection for initial model downloads |

Minimum requirements target single-model-at-a-time use. Larger models may run slowly, require CPU/RAM offloading, or need shorter context lengths.

### Recommended requirements

| Component | Recommended |
|---|---|
| CPU | Modern 8-core or better processor |
| RAM | 64 GB or more |
| GPU | NVIDIA GPU with 16–24 GB VRAM or more |
| Storage | 500 GB or more free NVMe SSD space |
| OS | Current 64-bit Linux distribution with up-to-date GPU drivers |
| Network | Stable broadband connection for downloads and updates |

More RAM and VRAM improve the ability to run larger models, use longer context windows, and reduce CPU offloading. Storage capacity alone does not make a model fit in memory.

### Initial deployment target

The project was initially planned around an HP Victus 15-fa2701wm with an Intel Core i5-13420H, NVIDIA RTX 4050 Laptop GPU (6 GB VRAM), 32 GB DDR4-3200 RAM, and approximately 400 GB available SSD space. This is an example minimum-tier deployment target, not the recommended hardware configuration.

## Quick start

```zsh
chmod +x scripts/install-models.sh
./scripts/install-models.sh
```

The installer is written in Bash (`#!/usr/bin/env bash`) but can be launched directly from Zsh. Do not `source` it.

## What it does

- Installs Ollama if it is not already installed, using the official installer.
- If a systemd-managed Ollama service exists, configures conservative single-model loading defaults.
- Pulls the nine unique models used by the three profiles.
- Prints the installed model inventory and basic hardware diagnostics.

It does not install Open WebUI or implement persistent conversation profiles. See `docs/PROFILES.md`.

## Runtime guidance

- Keep one large model loaded at a time.
- Start large models with a 2K–4K context and increase only after testing memory use and stability.
- Avoid concurrent inference with multiple large models on systems with limited RAM.
- Advertised context windows describe model capability; they do not guarantee that a computer can run at that context length.
- Expect CPU/RAM offloading when model weights exceed available VRAM.

The installer sets `OLLAMA_MAX_LOADED_MODELS=1`, `OLLAMA_NUM_PARALLEL=1`, and `OLLAMA_KEEP_ALIVE=5m`. It does not set a global context length or expose Ollama to the network.

The full model collection is expected to require roughly 120 GB of downloads, depending on exact tags and quantizations. Keep additional free space for updates, temporary files, and other applications.

## Project documentation

- `docs/HARDWARE_AND_RUNTIME.md` — hardware considerations and runtime configuration
- `docs/MODEL_CATALOG.md` — model list and intended roles
- `docs/PROFILES.md` — the three model combinations and conversation-level profile design

## Repository layout

```text
.
├── README.md
├── .gitignore
├── docs/
│   ├── HARDWARE_AND_RUNTIME.md
│   ├── MODEL_CATALOG.md
│   └── PROFILES.md
└── scripts/
    └── install-models.sh
```
