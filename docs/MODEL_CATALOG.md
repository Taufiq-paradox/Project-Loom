# Model catalog

This catalog describes each model's **distinct responsibility within each profile**. A model can appear in more than one profile, but its job is intentionally different depending on the workflow. Shared models are installed once and reused.

## Profile 1 — Academic, Engineering and Mathematics

| Ollama tag | Unique role in this profile |
|---|---|
| `gemma4:26b` | **Primary engineering tutor.** Develops step-by-step explanations, connects theory to mechatronics applications, and works through technical problems. |
| `gpt-oss:20b` | **Independent mathematical verifier.** Checks derivations, assumptions, calculations and alternative solution paths rather than simply repeating the primary model's explanation. |
| `llama3.1:8b` | **Concept simplifier and answer reviewer.** Re-explains difficult ideas in simpler language and checks whether an explanation is clear and internally consistent. |
| `glm-ocr:latest` | **Source-page reader.** Extracts text, equations, tables and diagram content from scanned notes, textbook pages and photographed question sheets. |
| `nomic-embed-text:latest` | **Academic knowledge retrieval.** Creates embeddings for course materials and notes so a retrieval system can find relevant passages. It is an embedding model, not a chat assistant. |
| `qwen3:8b` | **Prompt architect for academic tasks.** Converts a learning objective or engineering question into a precise prompt with assumptions, required derivation steps, notation, constraints and expected answer format. |

## Profile 2 — Programming, Coding and Development

| Ollama tag | Unique role in this profile |
|---|---|
| `glm-4.7-flash` | **Primary coding agent.** Handles implementation, debugging, tool-oriented coding workflows and iterative development tasks. |
| `qwen3.6:35b-a3b` | **Advanced codebase analyst.** Tackles complex architecture questions, multi-file reasoning, repository-wide changes and difficult debugging cases. |
| `llama3.1:8b` | **Independent code reviewer.** Reviews proposed changes for readability, likely bugs, edge cases and simpler alternatives. |
| `qwen3:8b` | **Prompt architect for software tasks.** Turns feature requests and bug reports into reproducible coding prompts with environment details, acceptance criteria, constraints, test expectations and clear deliverables. |

## Profile 3 — Research, Reasoning and Document Production

| Ollama tag | Unique role in this profile |
|---|---|
| `gemma4:31b` | **Primary long-form author.** Produces structured research synthesis, detailed explanations and polished first drafts of reports and technical documents. |
| `gpt-oss:20b` | **Analytical critic and reasoning auditor.** Challenges claims, checks argument structure, identifies unsupported conclusions and tests the strength of the reasoning. |
| `qwen3.6:27b` | **Research synthesiser and technical drafter.** Organises source material, compares viewpoints and develops alternative technical explanations or document drafts. |
| `llama3.1:8b` | **Editorial reviewer.** Performs a separate pass for clarity, consistency, concision, grammar and summarisation. |
| `nomic-embed-text:latest` | **Research-library retrieval.** Indexes papers, books and notes for semantic search and retrieval-augmented generation (RAG). It does not generate prose. |
| `qwen3:8b` | **Prompt architect for research and documents.** Builds research prompts with scope, source requirements, research questions, evidence standards, citation expectations, synthesis structure and output specifications. |

## Shared-model role distinctions

- `qwen3:8b` is the dedicated prompt-generation model in all three profiles. Its prompt templates and constraints should change with the selected profile; it should not simply produce the same generic prompt for every task.
- `llama3.1:8b` acts as a simplifier/reviewer in academic work, a code reviewer in development, and an editor in document production.
- `gpt-oss:20b` is used for independent mathematical checking in Profile 1 and critical reasoning/auditing in Profile 3.
- `nomic-embed-text:latest` is used only where document retrieval is useful. It generates embeddings, not chat responses.

## Model and hardware notes

- Ten unique model tags are listed across the three profiles. Shared models should be pulled once, not duplicated per profile.
- `nomic-embed-text` is the standard embedding model, not a MoE chat model.
- Gemma 4 26B is an MoE model; Gemma 4 31B is dense.
- Qwen 35B-A3B was retained for advanced coding capability despite exceeding the earlier preferred inactive-parameter ceiling.
- The model tags and available quantizations can change. Verify current availability in the Ollama model library if a pull fails.
- The prompt-generation model is a proposed addition to the collection; ensure the `qwen3:8b` tag is available in the Ollama library before relying on the installer entry.
