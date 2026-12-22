# Project Loom — model catalogue

This catalogue is organised in two layers:

1. **General role of every model** — what the model is broadly suited to, independent of any profile.
2. **Role within each combination** — the specific responsibility assigned to that model when it is included in a particular profile.

A model may therefore have one general role but a different specialised assignment in each combination.

## 1. General roles of all models

| Model tag | General role | General capabilities / purpose |
|---|---|---|
| `gemma4:26b` | General-purpose technical and analytical assistant | Technical explanations, structured reasoning, problem-solving and multimodal-capable assistance; MoE model in the 26B-A4B class. |
| `gpt-oss:20b` | Reasoning and analytical verification model | Multi-step reasoning, mathematical analysis, checking assumptions and independently reviewing proposed solutions. |
| `llama3.1:8b` | Lightweight general-purpose assistant | Explanations, summarisation, rewriting, quick reviews and lower-resource fallback tasks. |
| `glm-ocr:latest` | Optical character recognition model | Extracting text and structured information from scanned pages, images, equations, tables and document layouts. |
| `nomic-embed-text:latest` | Text embedding model | Converting text into vector embeddings for semantic search, document indexing and retrieval-augmented generation (RAG). It is not a conversational model. |
| `glm-4.7-flash` | Agentic coding and reasoning model | Programming, debugging, tool-oriented workflows and multi-step technical tasks. |
| `qwen3.6:35b-a3b` | Advanced coding and technical reasoning model | Complex programming, codebase understanding, debugging and demanding technical analysis. |
| `gemma4:31b` | General-purpose long-form synthesis model | Detailed explanations, research synthesis, structured writing and document drafting; dense model. |
| `qwen3.6:27b` | General-purpose research and technical assistant | Research analysis, technical drafting, synthesis and alternative reasoning. |
| `qwen3:8b` | Prompt engineering and instruction-design model | Turning goals into precise prompts, improving instructions, creating reusable templates and specifying output formats and constraints. |

## 2. Model roles within each combination

The roles below are intentionally profile-specific. They describe why each model is included in that combination, rather than repeating its general capabilities.

### Combination 1 — Academic, Engineering and Mathematics

| Model tag | Unique role in this combination |
|---|---|
| `gemma4:26b` | **Primary engineering tutor:** develops step-by-step explanations, teaches core mechatronics concepts and works through engineering problems. |
| `gpt-oss:20b` | **Independent mathematical verifier:** checks derivations, equations, assumptions, units and numerical reasoning produced during problem-solving. |
| `llama3.1:8b` | **Alternative concept explainer:** provides simpler explanations, quick recaps and a second perspective when a topic is difficult to understand. |
| `glm-ocr:latest` | **Syllabus and textbook digitiser:** extracts equations, diagrams, tables and text from lecture notes, textbook scans and question papers. |
| `nomic-embed-text:latest` | **Academic knowledge retrieval:** indexes textbooks, notes and question banks so relevant passages can be retrieved for study questions. |
| `qwen3:8b` | **Engineering prompt architect:** turns an academic task into a precise prompt with the required givens, assumptions, derivation steps, constraints and answer format. |

### Combination 2 — Programming, Coding and Development

| Model tag | Unique role in this combination |
|---|---|
| `glm-4.7-flash` | **Primary coding agent:** handles implementation, debugging and tool-oriented development tasks as the first-choice programming model. |
| `qwen3.6:35b-a3b` | **Complex codebase specialist:** analyses larger repositories, plans architectural changes and tackles difficult multi-file programming problems. |
| `llama3.1:8b` | **Independent code reviewer:** checks code for clarity, likely bugs, maintainability and simpler alternative implementations. |
| `qwen3:8b` | **Coding prompt architect:** converts software requirements into precise prompts containing language, framework, interfaces, constraints, tests and acceptance criteria. |

### Combination 3 — Research, Reasoning and Document Production

| Model tag | Unique role in this combination |
|---|---|
| `gemma4:31b` | **Principal document author:** produces substantial, coherent research drafts, technical reports and polished long-form documents. |
| `gpt-oss:20b` | **Reasoning and evidence auditor:** challenges claims, checks logical consistency and identifies unsupported conclusions in research and analytical drafts. |
| `qwen3.6:27b` | **Research synthesis specialist:** compares information, organises findings and develops alternative technical interpretations and draft structures. |
| `llama3.1:8b` | **Editorial quality reviewer:** proofreads, summarises, improves readability and flags repetition or unclear wording. |
| `nomic-embed-text:latest` | **Research-library retrieval:** indexes reference documents and retrieves semantically relevant material from the research archive. |
| `qwen3:8b` | **Research prompt architect:** designs research prompts with scope, research questions, source requirements, evaluation criteria and a clearly specified deliverable. |

## 3. Shared-model overview

Some models appear in more than one combination. They are installed once and reused, but their assigned responsibility changes with the active profile.

| Shared model | Combination 1 | Combination 2 | Combination 3 |
|---|---|---|---|
| `llama3.1:8b` | Alternative concept explainer | Independent code reviewer | Editorial quality reviewer |
| `qwen3:8b` | Engineering prompt architect | Coding prompt architect | Research prompt architect |
| `gpt-oss:20b` | Mathematical verifier | — | Reasoning and evidence auditor |
| `nomic-embed-text:latest` | Academic knowledge retrieval | — | Research-library retrieval |

## Notes

- The collection contains **10 unique model tags** across the three combinations. Shared models should be downloaded only once.
- `nomic-embed-text:latest` is an embedding model for retrieval workflows, not a chat model.
- The standard `nomic-embed-text` model is not a MoE model.
- `gemma4:26b` is the MoE model in the Gemma 4 26B-A4B class; `gemma4:31b` is dense.
- Model tags, quantisations and package sizes may change. Check the current Ollama library if a pull fails.
