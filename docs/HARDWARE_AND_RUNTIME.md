# Hardware and runtime

| Component | Specification |
|---|---|
| Laptop | HP Victus 15-fa2701wm |
| CPU | Intel Core i5-13420H |
| GPU | NVIDIA RTX 4050 Laptop, 6 GB VRAM |
| RAM | 32 GB DDR4-3200, fixed |
| Storage | 512 GB SSD; about 400 GB available for AI |
| OS | Cutefish OS 1.0 based on Debian 13 Trixie |
| Shell | Zsh |

RAM is the main constraint. Most large model weights will not fit in 6 GB VRAM; Ollama may offload some layers to GPU and run the rest in system RAM/CPU.

Recommendations:
1. Keep one large model loaded at a time.
2. Begin with 2K–4K context for large models.
3. Avoid parallel large-model inference.
4. Advertised long context is not a guarantee this laptop can run it.
5. Keep free SSD space for updates and temporary files.

The systemd override configured by the installer is:
```ini
[Service]
Environment="OLLAMA_MAX_LOADED_MODELS=1"
Environment="OLLAMA_NUM_PARALLEL=1"
Environment="OLLAMA_KEEP_ALIVE=5m"
```

The script uses Bash, but is launched normally from Zsh:
```zsh
./scripts/install-models.sh
```
