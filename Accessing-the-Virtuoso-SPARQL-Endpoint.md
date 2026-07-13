# Accessing the SPARQL Endpoint

How to run SPARQL queries against the production data lake from a web browser. For command-line/`isql` access, see [[Server Access]].

## In the browser

The production SPARQL endpoint has a query UI at **[https://virtuoso.simssa.ca/sparql/](https://virtuoso.simssa.ca/sparql/)**. Type a SPARQL query and run it — no login required for read queries.

Queries in the browser UI are plain SPARQL (unlike the `isql` shell, which needs a leading `SPARQL` keyword and a trailing `;`). For example, to count the triples in one graph:

```sparql
SELECT (COUNT(*) AS ?count)
WHERE { GRAPH <https://linkedmusic.ca/graphs/diamm/> { ?s ?p ?o } }
```

The convenience prefixes listed in [[List of Prefixes for SPARQL Queries]] are preloaded, so you can usually write `wdt:P175` instead of the full IRI.

## Counting triples per graph

To see everything currently in the store and how large each subgraph is, count triples grouped by named graph:

```sparql
SELECT ?g (COUNT(*) AS ?count)
WHERE {
  GRAPH ?g { ?s ?p ?o }
}
GROUP BY ?g
ORDER BY DESC(?count)
```

This is the query used to report per-dataset triple counts on the [[Project Status & Roadmap|Project Status]] page.

## From the command line

To query from an `isql` shell on the server instead (e.g. for administrative queries or bulk work), see [[Server Access]] for how to SSH in and open the shell, and [[ISQL Reference|ISQL (Virtuoso)]] for working inside it.
