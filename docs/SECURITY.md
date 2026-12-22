# Security notes

Project Loom is intended for personal use on a trusted computer.

- Keep Open WebUI bound to a trusted local environment. The supplied Compose file uses host networking; protect its configured port with the host firewall and do not forward it from your router.
- Keep Open WebUI authentication enabled and use a unique, strong administrator password.
- Do not expose the Ollama API to the LAN or internet unless you deliberately configure authentication, network controls, and a secure access path. The installer does not change Ollama's bind address.
- Treat prompts, uploaded files, retrieved documents, and model outputs as potentially sensitive. Local inference reduces third-party transmission but does not protect data from other users or malware on the same machine.
- Back up Open WebUI data and protect backup archives; they may contain chat history and uploaded documents.
- Review container image updates and the official Ollama install script before deploying updates.
- Do not assume that local model output is correct. Verify engineering calculations, code, citations, and safety-critical decisions independently.
