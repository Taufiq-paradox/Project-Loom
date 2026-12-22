# Conversation profiles

The intended design is one profile per conversation. Within that conversation, the user can choose one model from the assigned profile for each question. The profile remains fixed for the chat lifetime unless explicitly changed.

## Profile 1 — Academic, Engineering and Mathematics
- `gemma4:26b` — main engineering tutor, explanations and technical problem-solving
- `gpt-oss:20b` — independent mathematical reasoning and verification
- `llama3.1:8b` — alternative explanations and answer review
- `glm-ocr:latest` — OCR for scans, equations, tables and diagrams
- `nomic-embed-text:latest` — document retrieval / RAG

## Profile 2 — Programming, Coding and Development
- `glm-4.7-flash` — primary coding agent, debugging and tool workflows
- `qwen3.6:35b-a3b` — complex programming and repository analysis
- `llama3.1:8b` — alternative code review and debugging

## Profile 3 — Research, Reasoning and Document Production
- `gemma4:31b` — detailed writing and research synthesis
- `gpt-oss:20b` — reasoning and analytical review
- `qwen3.6:27b` — alternative research and technical drafting
- `llama3.1:8b` — critique, proofreading and summarisation
- `nomic-embed-text:latest` — research archive and retrieval

## Implementation note
Ollama serves models; Open WebUI provides the interface. A normal model selector does not necessarily lock a profile to a conversation. The desired behaviour requires application-level conversation metadata: save the selected profile at chat creation, filter the model selector to that profile, and allow per-question model selection only within the filtered list.

This repository documents the design; it does not implement the Open WebUI extension/router.
