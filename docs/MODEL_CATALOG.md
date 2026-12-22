# Model catalog

| Ollama tag | Role |
|---|---|
| `gemma4:26b` | Main engineering tutor; Gemma 4 26B-A4B MoE |
| `gpt-oss:20b` | Independent reasoning and mathematical verification |
| `llama3.1:8b` | Alternative explanations, review and summarisation |
| `glm-ocr:latest` | OCR for scans, equations, tables and diagrams |
| `nomic-embed-text:latest` | Embeddings for document retrieval / RAG |
| `glm-4.7-flash` | Primary coding agent |
| `qwen3.6:35b-a3b` | Advanced coding and repository analysis |
| `gemma4:31b` | Detailed writing and research synthesis; dense model |
| `qwen3.6:27b` | Alternative research and technical drafting |

Nine unique models are used across the profiles. Shared models are pulled once and reused.

Notes:
- `nomic-embed-text` is the standard embedding model, not a MoE chat model.
- Gemma 4 26B is MoE; Gemma 4 31B is dense.
- Qwen 35B-A3B was retained for coding capability despite exceeding the earlier preferred inactive-parameter ceiling.
- Tags and package sizes can change; verify current availability if a pull fails.
