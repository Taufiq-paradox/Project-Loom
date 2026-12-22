# Model catalog

This catalogue separates each model's **general role** (what it is broadly useful for) from its **unique role in each profile** (the specific responsibility it receives in that combination). A model can therefore have the same general capability but a different assigned job depending on the selected profile.

## Profile 1 — Academic, Engineering and Mathematics

| Model | General role | Unique role in this combination |
|---|---|---|
| `gemma4:26b` | General-purpose reasoning, explanation and multimodal assistance | **Primary engineering tutor:** teaches mechatronics and engineering concepts, develops step-by-step derivations, and works through technical problems. |
| `gpt-oss:20b` | Analytical reasoning, structured problem-solving and verification | **Independent mathematics verifier:** checks derivations, equations, assumptions and numerical reasoning produced by the primary tutor. |
| `llama3.1:8b` | Lightweight text generation, summarisation and review | **Alternative explainer:** gives a simpler second explanation, identifies unclear teaching passages and reviews answers for readability. |
| `glm-ocr:latest` | Optical character recognition and document visual-text extraction | **Academic source digitiser:** extracts text, equations, tables and diagram labels from scanned textbooks, lecture notes and question papers. |
| `nomic-embed-text:latest` | Text embeddings for semantic search and retrieval | **Course-material retriever:** supports retrieval-augmented search across textbooks, notes, syllabi and question banks. |
| `qwen3:8b` | Instruction following, prompt drafting and prompt refinement | **Engineering prompt architect:** converts academic or engineering tasks into precise prompts with required givens, assumptions, derivation steps, units and answer formats. |

## Profile 2 — Programming, Coding and Development

| Model | General role | Unique role in this combination |
|---|---|---|
| `glm-4.7-flash` | Agentic reasoning, coding and tool-oriented task execution | **Primary software developer:** handles implementation, debugging, iterative coding tasks and development workflows. |
| `qwen3.6:35b-a3b` | Advanced code reasoning, complex instruction handling and large-task analysis | **Architecture and repository analyst:** handles difficult algorithm design, multi-file codebase analysis, refactoring plans and complex technical decisions. |
| `llama3.1:8b` | Lightweight text generation, summarisation and review | **Independent code reviewer:** performs a second-pass review for bugs, readability, maintainability and likely edge cases. |
| `qwen3:8b` | Instruction following, prompt drafting and prompt refinement | **Coding prompt architect:** turns software requirements into implementation-ready prompts with language, framework, interfaces, constraints, tests and acceptance criteria. |

## Profile 3 — Research, Reasoning and Document Production

| Model | General role | Unique role in this combination |
|---|---|---|
| `gemma4:31b` | General-purpose long-form reasoning, writing and synthesis | **Lead research writer:** develops detailed research explanations, organises evidence and produces the first complete draft of technical documents. |
| `gpt-oss:20b` | Analytical reasoning, structured problem-solving and verification | **Research reasoning auditor:** challenges assumptions, checks argument consistency and identifies unsupported conclusions or gaps in analysis. |
| `qwen3.6:27b` | Technical reasoning, synthesis and structured drafting | **Research synthesiser:** compares sources and viewpoints, organises findings into coherent themes, and prepares alternative technical drafts. |
| `llama3.1:8b` | Lightweight text generation, summarisation and review | **Editorial quality reviewer:** checks clarity, structure, repetition, grammar and consistency, and produces concise summaries. |
| `nomic-embed-text:latest` | Text embeddings for semantic search and retrieval | **Research-library retriever:** supports semantic discovery and retrieval across papers, reports, books and the user's research archive. |
| `qwen3:8b` | Instruction following, prompt drafting and prompt refinement | **Research and document prompt architect:** creates structured prompts for literature reviews, source comparison, synthesis, report writing and document formatting. |

## Shared-model policy

Models appearing in multiple profiles are installed once and reused. Their general capabilities remain the same, while their profile-specific responsibilities change with the selected combination. In particular, `llama3.1:8b`, `gpt-oss:20b`, `nomic-embed-text:latest` and `qwen3:8b` have different assigned jobs depending on the profile.

## Hardware and model-use notes

- `nomic-embed-text:latest` is an embedding model for retrieval, not a conversational chat model.
- `glm-ocr:latest` is a specialised OCR model, not a general-purpose tutor.
- `gemma4:26b` is the MoE model in the Gemma pair; `gemma4:31b` is dense.
- The larger models may need CPU/RAM offloading and short context lengths on systems with limited VRAM.
- Model tags, quantisations and package sizes can change. Check the current Ollama library if a pull fails.
