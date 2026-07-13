# NL2SPARQL Overview

Natural-language querying of the data lake is handled by **SESEMMI**, a separate application. This page orients you to what SESEMMI is, where its prompt and ontology live, and how it's evaluated. For the reasoning behind its query-generation rules, see [[NLQ2SPARQL Design Rationale]].

## What SESEMMI is

**SESEMMI** (Search Engine System for Enhancing Music Metadata Interoperability) is the production natural-language-to-SPARQL system for LinkedMusic. A user types a question in plain language; SESEMMI translates it to SPARQL, runs it against the Virtuoso store, and shows the results.

- **Live app:** [https://sesemmi.linkedmusic.ca/](https://sesemmi.linkedmusic.ca/)
- **Source:** the [SESEMMI repository](https://github.com/DDMAL/SESEMMI) — a Next.js front-end plus a Python `llm-service`
- **Endpoint it queries:** the production triplestore at `https://virtuoso.simssa.ca/sparql`

## How it works (at a glance)

The `llm-service` runs a [LangGraph](https://langchain-ai.github.io/langgraph/) pipeline:

```
intake → retrieve → generate → validate → execute → answer
```

- On invalid SPARQL, `validate` loops back to `generate` (bounded by `MAX_REPAIR_ITERATIONS`).
- After `answer`, an optional semantic judge can trigger a regeneration loop.
- The generator is grounded on per-database **ontology chunks** and **few-shot examples**, with optional RAG retrieval.

## Where the prompt and ontology live (canonical sources)

SESEMMI's generation context is maintained **in code**, not on this wiki. When the ontology changes (e.g. a new dataset, or a corrected property mapping), these are the files to update:

| What | File in the SESEMMI repo |
|---|---|
| Per-database ontology chunks | `llm-service/app/graph/schema_corpus.py` |
| Few-shot example queries | `llm-service/app/graph/examples.py` |
| Pipeline nodes (intake/retrieve/generate/validate/execute/answer) | `llm-service/app/graph/` |

The design rules these encode — the `wdt:P2888` pivot, verifying types locally with `rdf:type`, preferring `mb:Work` over `mb:Recording`, avoiding string matching, and the federated-query constraints — are explained on the [[NLQ2SPARQL Design Rationale]] page.

## Evaluation

SESEMMI ships a benchmark harness for measuring NL→SPARQL accuracy across LLM providers, documented in [`eval/EVAL_GUIDELINE.md`](https://github.com/DDMAL/SESEMMI/blob/main/eval/EVAL_GUIDELINE.md). In short: a benchmark CSV of `id, category, nl, gold_sparql` rows is converted to the `text2sparql-client` YAML format, then run either locally against any provider (`eval/text2sparql/local_eval.sh`) or as a SLURM job on the DRAC cluster with Ollama (`eval/text2sparql/submit_eval.sh`). Runs emit predicted SPARQL, executed result sets, and accuracy metrics.

The benchmark queries themselves follow the four-challenge taxonomy documented in [[Sample LinkedMusic Queries]].
