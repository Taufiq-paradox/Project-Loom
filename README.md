# Project Loom

**A private AI workstation running on your own computer with Ollama and Open WebUI, where specialised models handle engineering and maths, coding, and research and documents from one place.**

Project Loom brings a curated collection of local language, OCR, and embedding models together behind one interface. It is designed for offline-capable, locally processed work after the models and required container images have been downloaded. No cloud model API is required for the core setup.

> **Project status:** The model inventory, runtime installer, Open WebUI deployment, health check, backup helper, and profile definitions are included. The three profiles are documented and selectable as model groups, but automatic conversation-level profile locking is not implemented by stock Open WebUI. See [Profiles and conversation workflow](docs/PROFILES.md).

## At a glance

- **Runtime:** Ollama
- **Interface:** Open WebUI (Docker Compose)
- **Profiles:** Academic / Engineering / Mathematics; Programming / Coding / Development; Research / Reasoning / Document Production
- **Models:** 10 unique model tags across the three profiles
- **Target OS:** 64-bit Linux; the reference machine uses Cutefish OS 1.0 based on Debian 13 Trixie

## Quick start

### 1. Prerequisites

Install Docker Engine with the Compose plugin, `curl`, and the NVIDIA driver if GPU acceleration is desired. Confirm Docker works for your user. The Ollama installer may require `sudo`.

### 2. Install Ollama and pull the model collection

```bash
chmod +x scripts/*.sh
./scripts/install-models.sh
```

The installer installs Ollama if needed, applies conservative systemd service defaults when a systemd-managed service is present, and pulls the ten model tags sequentially. Downloads are large; see [hardware and runtime](docs/HARDWARE_AND_RUNTIME.md) before starting.

### 3. Start Open WebUI

```bash
docker compose up -d
```

Open `http://127.0.0.1:3000` in your browser and create the first administrator account. The Compose service uses host networking so Open WebUI can reach the Ollama service at `127.0.0.1:11434` without exposing Ollama on the LAN.

To inspect the service:

```bash
docker compose ps
docker compose logs -f open-webui
```

### 4. Verify the installation

```bash
./scripts/health-check.sh
```

### 5. Configure your workflow

Read [profiles and conversation workflow](docs/PROFILES.md) and [model catalogue](docs/MODEL_CATALOG.md). Use Open WebUI model access and workspace controls to organise the profile models. The `config/profiles.yaml` file is the canonical project-side profile inventory; stock Open WebUI does not automatically consume it.

## Hardware expectations

The reference laptop has an Intel Core i5-13420H, NVIDIA RTX 4050 Laptop GPU with 6 GB VRAM, 32 GB DDR4 RAM, and about 400 GB of available SSD space. This is a constrained setup for the larger models: expect CPU/RAM offloading and slower inference. Use one large model at a time and begin with a 2K–4K context. The full collection is expected to use roughly 120 GB or more, depending on actual model package sizes and quantisations.

See [hardware and runtime](docs/HARDWARE_AND_RUNTIME.md) for details and safety notes.

## Project structure

```text
Project-Loom/
├── README.md
├── compose.yaml
├── .env.example
├── .gitignore
├── config/
│   └── profiles.yaml
├── docs/
│   ├── HARDWARE_AND_RUNTIME.md
│   ├── MODEL_CATALOG.md
│   ├── PROFILES.md
│   ├── SETUP_AND_OPERATIONS.md
│   └── SECURITY.md
└── scripts/
    ├── install-models.sh
    ├── health-check.sh
    └── backup-open-webui.sh
```

## Operations

- Start: `docker compose up -d`
- Stop: `docker compose down` (keeps the named data volume)
- Update Open WebUI: `docker compose pull && docker compose up -d`
- View logs: `docker compose logs -f open-webui`
- Check services: `./scripts/health-check.sh`
- Back up Open WebUI data: `./scripts/backup-open-webui.sh`

For full procedures, see [setup and operations](docs/SETUP_AND_OPERATIONS.md).

## Limitations

- Ollama and Open WebUI are separate services. This repository does not patch either upstream project.
- The profile manifest is documentation/configuration data; it is not a live Open WebUI plugin.
- `nomic-embed-text:latest` is an embedding model, not a chat model. `glm-ocr:latest` is an OCR model and may require a compatible image/document workflow.
- Model tags and package sizes can change. If a pull fails, check the current Ollama library and update the manifest and installer together.

## License

No license has been selected for this repository. Until one is added, treat the project files as all-rights-reserved and do not assume permission to redistribute them.
