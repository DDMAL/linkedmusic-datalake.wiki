# Cross-Database Queries

How to query across LinkedMusic named graphs and federate with external
endpoints such as Wikidata. Examples using production graph IRIs target
[the Virtuoso endpoint](https://virtuoso.simssa.ca/sparql/), but were not rerun
there during the 29 October documentation review. Synthetic query controls and
candidate-model compatibility are documented in [[Preservation and Evaluation]].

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

When you need facts outside the lake, use `SERVICE` with explicit identifier
bindings. Some source nodes have P2888 matches; other reconciled fields directly
target QIDs. P2888 can also target non-Wikidata identifiers. Only a complete
canonical item IRI is a Wikidata join key, and agreement does not independently
verify the source reconciliation.

```sparql
PREFIX wdt: <http://www.wikidata.org/prop/direct/>
SELECT ?local ?wikidataItem ?population
WHERE {
  {
    SELECT DISTINCT ?local ?wikidataItem WHERE {
      GRAPH <https://linkedmusic.ca/graphs/diamm/> {
        ?local a <https://linkedmusic.ca/graphs/diamm/City> ;
               wdt:P2888 ?wikidataItem .
        FILTER(isIRI(?wikidataItem) && REGEX(STR(?wikidataItem),
          "^http://www[.]wikidata[.]org/entity/Q[1-9][0-9]*$"))
      }
    }
    LIMIT 25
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

Two external endpoints also require a reviewed shared identifier to establish
a join. The older title-search example below only retrieves candidate pairs:
its SERVICE blocks have no shared variables, so results form a Cartesian
product. It does **not** establish work or author identity and should not be
used as a cross-dataset evaluation answer.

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

## 5. Tested source-preserving identifier joins

The completed identifier review keeps source nodes and explicit graph scopes.
It adds no global node replacement, P2888 transitivity or `owl:sameAs` rules.
Use the datalake repository's `evaluation/queries/` examples:

- `identifier_entities.rq` returns the source graph, record, referenced entity,
  canonical QID and whether the route is direct or one P2888 edge.
- `identifier_cross_graph.rq` resolves each side in its own selected graph and
  retains both source records/entities. A match in a third graph is not borrowed.
- `identifier_link_audit.rq` retains every supplied target and classifies canonical
  QIDs, variant QID IRIs, other IRIs and literals.

These use synthetic graph IRIs and have six regression tests. Select the actual
data graphs and source-supported relation before adapting them. Keep competing
matches visible. Do not normalize strings inside a query to conceal differences
between literal, HTTPS and canonical HTTP RDF terms.

The 14 competency queries in `evaluation/queries/` are separate controls with
hand-authored expected answers. MusicBrainz broad contributors need the matching
schema graph; APSearch interval overlap needs paired observation bounds. Neither
representation is automatically available in production. See [[Preservation and Evaluation]].
