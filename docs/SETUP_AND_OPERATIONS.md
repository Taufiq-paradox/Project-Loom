# Setup and operations

## Prerequisites

- 64-bit Linux.
- Docker Engine and the Docker Compose plugin.
- `curl`, `bash`, and standard command-line utilities.
- NVIDIA driver and a working `nvidia-smi` command if NVIDIA acceleration is expected.
- Sufficient disk space for all selected model downloads and Open WebUI data.

## Install model runtime

Run from the repository root:

```bash
chmod +x scripts/*.sh
./scripts/install-models.sh
```

The script uses the official Ollama install script when Ollama is missing. Review that upstream script before running it if you need a fully audited installation process. On a systemd host, the installer adds a service drop-in limiting loaded models and parallel requests. It does not set a global context length or bind Ollama to a network interface.

If Ollama is installed but not managed by systemd, start it using your normal service manager or run `ollama serve` in a terminal.

## Configure Open WebUI

Optional environment overrides can be placed in `.env`:

```bash
cp .env.example .env
```

Start the interface:

```bash
docker compose up -d
```

With the default configuration, open `http://127.0.0.1:3000`. The Compose file uses host networking so the container can access Ollama through loopback. This is intended for Linux. Host networking means the Open WebUI port is bound on the host network; use a host firewall and do not expose the port to untrusted networks. Create a strong administrator password.

## Verify

```bash
./scripts/health-check.sh
```

The check reports Ollama API availability, model inventory, Docker container state, and optional NVIDIA diagnostics. It does not benchmark inference quality or guarantee that every model fits in memory.

## Update

Update Open WebUI:

```bash
docker compose pull
docker compose up -d
```

Update Ollama using the official method for your installation. Review model changes before pulling new tags. Re-run `./scripts/install-models.sh` to ensure all listed model tags are present; this will pull missing or updated model content.

## Back up

```bash
./scripts/backup-open-webui.sh
```

The backup helper stops the Open WebUI container briefly, archives its named data volume, and starts the service again if it was running. Store the resulting archive somewhere outside the laptop. This backup covers Open WebUI data, not Ollama model weights.

## Stop and remove

Stop the service while preserving its data:

```bash
docker compose down
```

To remove the named Open WebUI data volume as well (destructive):

```bash
docker compose down -v
```

Do not run the destructive command unless you intend to delete Open WebUI accounts, settings, chats, and stored application data.
