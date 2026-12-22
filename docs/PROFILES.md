# Conversation profiles

The intended design is one profile per conversation. Within that conversation, the user can choose one model from the assigned profile for each question. The profile remains fixed for the chat lifetime unless explicitly changed.

## Profile 1 — Academic, Engineering and Mathematics
- `gemma4:26b` — primary engineering tutor for explanations and technical problem-solving
- `gpt-oss:20b` — independent mathematical verifier for derivations, calculations and assumptions
- `llama3.1:8b` — concept simplifier and explanation reviewer
- `glm-ocr:latest` — reader for scanned pages, equations, tables and diagrams
- `nomic-embed-text:latest` — semantic retrieval from course materials and notes
- `qwen3:8b` — prompt architect for academic and engineering tasks

## Profile 2 — Programming, Coding and Development
- `glm-4.7-flash` — primary coding agent for implementation and debugging
- `qwen3.6:35b-a3b` — advanced codebase analyst for complex architecture and repository-wide reasoning
- `llama3.1:8b` — independent code reviewer for bugs, edge cases and readability
- `qwen3:8b` — prompt architect for coding tasks, bug reports and test specifications

## Profile 3 — Research, Reasoning and Document Production
- `gemma4:31b` — primary long-form author for research synthesis and technical documents
- `gpt-oss:20b` — analytical critic and reasoning auditor
- `qwen3.6:27b` — research synthesiser and alternative technical drafter
- `llama3.1:8b` — editorial reviewer for clarity, grammar and consistency
- `nomic-embed-text:latest` — semantic retrieval from research archives
- `qwen3:8b` — prompt architect for research questions, evidence requirements and document specifications

## Implementation note
Ollama serves models; Open WebUI provides the interface. A normal model selector does not necessarily lock a profile to a conversation. The desired behaviour requires application-level conversation metadata: save the selected profile at chat creation, filter the model selector to that profile, and allow per-question model selection only within the filtered list.

This repository documents the design; it does not implement the Open WebUI extension/router.
