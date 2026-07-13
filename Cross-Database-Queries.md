# Cross-Database Queries

How to query across the LinkedMusic named graphs in one store, and how to federate with external endpoints such as Wikidata. All examples run against the production endpoint, [https://virtuoso.simssa.ca/sparql/](https://virtuoso.simssa.ca/sparql/).

Every dataset in the data lake lives in its own **named graph** within a single Virtuoso store (see [[List of Prefixes for SPARQL Queries]] for the full list of graph IRIs). Because they share one store, querying across datasets does **not** require federation — you just address more than one graph. Federation (`SERVICE`) is only needed to reach data that isn't in the lake at all, such as facts held only in Wikidata.

## 1. Across named graphs in the data lake

Wrap each graph pattern in a `GRAPH` block and combine them. For example, to count how many `wdt:P136` (genre) triples exist across both MusicBrainz and SIMSSA:

```sparql
SELECT (COUNT(*) AS ?count)
WHERE {
  { GRAPH <https://linkedmusic.ca/graphs/musicbrainz/> {
      ?s wdt:P136 ?o .
  } }
  UNION
  { GRAPH <https://linkedmusic.ca/graphs/simssadb/> {
      ?s wdt:P136 ?o .
  } }
}
```

To range over **every** graph at once, use a graph variable:

```sparql
SELECT ?g (COUNT(*) AS ?count)
WHERE { GRAPH ?g { ?s wdt:P136 ?o } }
GROUP BY ?g
```

> `FROM <graph-iri>` (optionally repeated) also selects graphs, but prefer explicit `GRAPH` blocks: they let you address several graphs distinctly in one query, and the NL→SPARQL system is constrained to emit `GRAPH` rather than `FROM` (see [[NLQ2SPARQL Design Rationale]]).

## 2. Federating with Wikidata

When you need information that isn't in the data lake, join out to Wikidata with `SERVICE <https://query.wikidata.org/sparql>`. The bridge is `wdt:P2888` (exact match): reconciled local entities carry a `P2888` triple pointing at their Wikidata entity URI, which you then use inside the `SERVICE` block.

```sparql
SELECT ?local ?wikidataItem ?population
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/diamm/> {
    ?local a <https://linkedmusic.ca/graphs/diamm/City> ;
           wdt:P2888 ?wikidataItem .
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?wikidataItem wdt:P1082 ?population .   # population, which the lake does not store
  }
}
```

Keep federated queries efficient and observe these constraints (Virtuoso is strict about them — see [[NLQ2SPARQL Design Rationale]] for the full list):

- Do **not** put a `SERVICE` block inside a `GRAPH` block or an `OPTIONAL` block.
- Do **not** nest a `SELECT` inside a `SERVICE` block.
- To avoid Virtuoso error **SP031**, resolve the local bindings first — e.g. with a subquery — so every variable used in the `SERVICE` call already has a value.
- Retrieve labels from the local graph where possible rather than round-tripping to Wikidata for them.

## 3. Across two external endpoints (advanced)

You can also federate between two external endpoints. This is rarely needed for LinkedMusic work, but the pattern is the same — one `SERVICE` block per endpoint, joined on a shared value. For example, matching a work across DBpedia and Wikidata by title:

```sparql
PREFIX dbpedia-owl: <http://dbpedia.org/ontology/>
SELECT *
WHERE {
  SERVICE <http://dbpedia.org/sparql> {
    ?dbpediaBook a dbpedia-owl:Book ;
                 dbpedia-owl:author ?dbpediaAuthor ;
                 rdfs:label ?title .
    FILTER(CONTAINS(LCASE(STR(?title)), "pride and prejudice"))
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?wikidataBook wdt:P50 ?wikidataAuthor ;
                  wdt:P1476 ?wdTitle .
    FILTER(CONTAINS(LCASE(STR(?wdTitle)), "pride and prejudice"))
  }
}
LIMIT 100
```

## 4. Sponger

Virtuoso's Sponger can retrieve external RDF (e.g. Wikidata) reachable from loaded data and materialize it into new named graphs. We do not currently enable this on production. If you want to experiment locally, see the **Sponger** section of the [[Virtuoso Setup Guide]].
