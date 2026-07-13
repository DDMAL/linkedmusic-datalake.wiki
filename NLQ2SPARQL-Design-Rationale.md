# NLQ2SPARQL Design Rationale

The *why* behind the rules our natural-language-to-SPARQL system follows when generating queries. The live prompt, ontology, and few-shot examples are maintained in code, not here — see [[NL2SPARQL Overview]] for where they live. This page records the reasoning so the constraints aren't lost or accidentally "simplified" away.

> This page used to carry a full copy of the generation prompt and the entire data-lake ontology. That duplication is gone: the ontology is regenerated from the live store (see [[The Full LinkedMusic Data Lake Ontology|The Full LinkedMusic Data Lake Ontology]]), and the working prompt + schema now live in the SESEMMI codebase (`llm-service/app/graph/schema_corpus.py`, `examples.py`). Keeping only the rationale here avoids a third copy drifting out of sync.

## How the ontology is meant to be read

The ontology we feed the model describes each LinkedMusic entity type (accessed via `rdf:type`), the properties it has, and — crucially — how to interpret each property's *object*:

- **Object is another class** (e.g. `diamm:City wdt:P17 diamm:Country`): the query must navigate to that class, then read *its* `wdt:P2888` to get the Wikidata Q-ID. You don't get the country's QID directly off the city.
- **Object is a placeholder string standing in for an entity** (e.g. `"country"@en`, `"performer"@en`, `"exact match"@en`): in the real graph the property links **directly to a Wikidata URI**.
- **Object is a data value** (e.g. `"publication date"@en`, `"label"`): in the real graph the property links to a **literal** (a date, string, coordinates…), not a URI.

Getting this three-way distinction wrong is the most common way a generated query silently returns nothing.

## Core rationale

- **`wdt:P2888` is the reconciliation pivot.** When a local entity is reconciled, `wdt:P2888` (exact match) points to its Wikidata entity. Resolving a Q-ID means following the linking path in the ontology to the right class and reading its `P2888` — not guessing a QID.
- **Verify types locally with `rdf:type`, not Wikidata `wdt:P31`.** Ask the LinkedMusic graph what something is. The one exception is entities that carry a local `wdt:P31` triple (notably `mb:Artist`, whose `P31` distinguishes human vs. musical group). Even then, only check `P31` inside the local graph — **never** inside a federated `SERVICE` block.
- **Prefer `mb:Work` over `mb:Recording`.** Very few `mb:Recording` entities are reconciled, because Wikidata carries information about songs/works, not specific recordings. Matching reconciled data against `mb:Work` yields far better results.
- **Avoid string matching — match on Q-IDs.** String matching is brittle. The exception is when the user explicitly asks for text/content search ("tracks with X in the title", "artists whose names contain Y"); there, `CONTAINS()`/`REGEX()` are appropriate.
- **Only federate for data that isn't in the lake.** Fully mine the LinkedMusic ontology first. Federate to Wikidata (`SERVICE <https://query.wikidata.org/sparql>`) only when the information appears nowhere in the local ontology, and keep such queries efficient (don't generate a flood of requests).
- **Retrieve labels locally.** Pull labels from the LinkedMusic graph rather than round-tripping to Wikidata, unless the query specifically asks for Wikidata labels.

## Federated-query constraints (Virtuoso is strict)

These exist because Virtuoso rejects or mis-plans certain federated shapes:

- Use `SELECT { GRAPH … { … } }`, **not** `SELECT … FROM` for named graphs.
- Do **not** place a `SERVICE` block inside a `GRAPH` block or an `OPTIONAL` block.
- Do **not** nest a `SELECT` inside a `SERVICE` block.
- Do **not** put type-verification triples (`wdt:P31` / `rdf:type`) inside a `SERVICE` block.
- To avoid Virtuoso error **SP031**, use a subquery *before* the `SERVICE` call, and ensure every variable is bound in a valid scope before it's used in a `FILTER`, `BIND`, or `OPTIONAL`.

## See also

- [[NL2SPARQL Overview]] — the production system (SESEMMI) and where the live prompt/ontology/examples live.
- [[Cross-Database Queries]] — the same federation constraints, with runnable examples.
