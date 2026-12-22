# Profiles and conversation workflow

Project Loom groups its models into three task-oriented profiles. The same model can appear in multiple profiles with a different assigned responsibility.

## Profile 1 — Academic, Engineering and Mathematics

| Model | Assigned responsibility |
|---|---|
| `gemma4:26b` | Primary engineering tutor for explanations and technical problem-solving |
| `gpt-oss:20b` | Independent mathematical verifier for derivations, calculations and assumptions |
| `llama3.1:8b` | Alternative concept explainer and simpler second perspective |
| `glm-ocr:latest` | OCR for scanned pages, equations, tables and diagrams |
| `nomic-embed-text:latest` | Embeddings for semantic retrieval from course materials and notes |
| `qwen3:8b` | Engineering prompt architect |

## Profile 2 — Programming, Coding and Development

| Model | Assigned responsibility |
|---|---|
| `glm-4.7-flash` | Primary coding agent for implementation and debugging |
| `qwen3.6:35b-a3b` | Complex codebase analysis and architecture specialist |
| `llama3.1:8b` | Independent code reviewer for bugs, edge cases and readability |
| `qwen3:8b` | Coding prompt architect |

## Profile 3 — Research, Reasoning and Document Production

| Model | Assigned responsibility |
|---|---|
| `gemma4:31b` | Principal long-form author for research synthesis and technical documents |
| `gpt-oss:20b` | Reasoning and evidence auditor |
| `qwen3.6:27b` | Research synthesis specialist and alternative technical drafter |
| `llama3.1:8b` | Editorial reviewer for clarity, grammar and consistency |
| `nomic-embed-text:latest` | Embeddings for research-archive retrieval |
| `qwen3:8b` | Research prompt architect |

## How to use the profiles in Open WebUI

1. Complete the model pulls and start Open WebUI.
2. Confirm the chat models appear in the model selector. Embedding and OCR models may not behave like ordinary chat models and should be used through compatible document/RAG workflows.
3. Use the profile tables above to choose the appropriate model for a task. Where your Open WebUI version supports model groups, workspaces, or model access controls, use those features to organise the models.
4. Keep the chosen profile consistent within a conversation. If you need to change task domains, start a new conversation and select a model from the other profile.

## Conversation-level profile locking: implementation status

The design goal is one profile per conversation, with the profile retained for the lifetime of that conversation and model choice restricted to models assigned to that profile. Stock Open WebUI's ordinary model selector does not, by itself, guarantee this behaviour. A true implementation requires an Open WebUI extension or maintained fork that:

- stores a profile identifier in conversation metadata when a chat is created;
- validates each selected model against that profile's allowlist;
- preserves the profile identifier when the conversation is renamed, reloaded, or continued;
- provides an explicit profile-change action with clear confirmation;
- handles deleted or unavailable models gracefully.

This repository currently documents the workflow and supplies `config/profiles.yaml` as the canonical inventory. It does **not** claim to implement profile locking or automatic model-selector filtering.
