# Sample LinkedMusic Queries

A small, curated set of example SPARQL queries showing what the data lake can do — from single-database lookups to cross-database questions no individual source could answer. This is a sample, not the full benchmark set; see [Where the full benchmark set lives](#where-the-full-benchmark-set-lives).

The independent datalake evaluation is separate from SESEMMI's examples: it
contains 14 competency query controls, a source-fidelity protocol and a planned
reconciliation review. See [[Preservation and Evaluation]] for results and
candidate-model compatibility. These production-oriented examples were not
rerun during the 29 October documentation refresh.

## What is SPARQL?

[SPARQL Protocol and RDF Query Language (SPARQL)](https://en.wikipedia.org/wiki/SPARQL) is the standard RDF query language developed by the W3C; it retrieves and combines information across RDF sources and is supported by both Wikidata and Virtuoso. See the [official documentation](https://www.w3.org/TR/sparql11-query/) for the full language.

All queries below run against the production endpoint, [https://virtuoso.simssa.ca/sparql/](https://virtuoso.simssa.ca/sparql/). The prefixes they use (`wd:`, `wdt:`, `diamm:`, `ts:`, …) are pre-loaded in the store — see [[Prefixes & Graph Names|List of Prefixes for SPARQL Queries]].

## The four-challenge taxonomy

Example queries are organized by an escalating benchmark taxonomy. Each rung isolates one capability the data lake adds, so a result can be attributed to a specific level. The same taxonomy is used to benchmark the natural-language query system (see [[NL2SPARQL Overview]]).

| Challenge | Definition |
| --- | --- |
| Challenge 1 | Find anything you can find via the database's website. |
| Challenge 2 | Find anything beyond what you can find on the website, because you have full access to the database. |
| Challenge 3 | Find anything you can find with the database plus the information in Wikidata (e.g. the gender of a musician). |
| Challenge 4 | Find anything across different databases and Wikidata. |

## Showcase queries

One query per rung, escalating from a single-database lookup to cross-database joins.

### Challenge 1 — website parity

**Compositions in DIAMM composed by Guillaume de Machaut.** The `wdt:P2888` (exact match) pivot resolves the reconciled composer node to its Wikidata QID.

```sparql
SELECT ?composition
WHERE {
  GRAPH diamm: {
    ?composer wdt:P2888 wd:Q200580 .
    ?composition wdt:P86 ?composer .
  }
}
```

### Challenge 2 — beyond the website

**Compositions by Mendelssohn in RISM written in 9/8 time.** Incipit-level metadata (time signature) that the RISM website does not expose as a search facet.

```sparql
SELECT ?source
WHERE {
  GRAPH rism: {
    ?source wdt:P86 ?mendelssohn .
    ?mendelssohn wdt:P2888 wd:Q46096 .
    ?source wdt:P1922 ?incipit .
    ?incipit wdt:P3440 "9/8" .
  }
}
```

### Challenge 3 — database + Wikidata

**The capital city of the country with the most sessions in The Session.** The session counts come from the lake; the capital is fetched from Wikidata through a federated `SERVICE` call, with the aggregation resolved first (see the federation constraints in [[Cross-Database Queries]]).

```sparql
SELECT ?capitalCity ?capitalCityLabel
WHERE {
  {
    SELECT ?country (COUNT(?session) AS ?sessionCount)
    WHERE {
      GRAPH ts: {
        ?session a ts:Session .
        ?session wdt:P17 ?country .
      }
    }
    GROUP BY ?country
    ORDER BY DESC(?sessionCount)
    LIMIT 1
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?country wdt:P36 ?capitalCity .
    ?capitalCity rdfs:label ?capitalCityLabel .
    FILTER (LANG(?capitalCityLabel) = "en")
  }
}
```

### Challenge 4 — across databases

**Weimar Jazz Database solos whose recording is also present in MusicBrainz.** Joined on the MusicBrainz recording ID stored directly on the Weimar track (`wdt:P4404`) — a direct crosswalk, no Wikidata hop needed.

```sparql
SELECT ?solo ?recording WHERE {
  GRAPH wjazzd: {
    ?solo a wjazzd:Solo ;
          wdt:P361 ?track .
    ?track wdt:P4404 ?mbid .
  }
  BIND(IRI(CONCAT("https://musicbrainz.org/recording/", ?mbid)) AS ?recording)
  GRAPH mb: {
    ?recording a mb:Recording .
  }
}
```

**Instruments in Global Jukebox songs indigenous to Madagascar, and the MusicBrainz recordings featuring those same instruments.** Both databases reconcile instruments to Wikidata, so `wdt:P2888` bridges them across graphs.

```sparql
SELECT DISTINCT ?wikidataInstrument ?recording WHERE {
  GRAPH gj: {
    ?song wdt:P495 wd:Q1019 .
    ?song wdt:P870 ?wikidataInstrument .
  }
  GRAPH mb: {
    ?recording wdt:P870 ?musicBrainzInstrument .
    ?musicBrainzInstrument wdt:P2888 ?wikidataInstrument .
  }
}
```

## Where the full benchmark set lives

This page is a curated sample. The complete, maintained benchmark queries live in the SESEMMI repository, not on this wiki:

- Query set: [`llm-service/app/graph/examples.py`](https://github.com/DDMAL/SESEMMI/blob/main/llm-service/app/graph/examples.py)
- Evaluation harness: [`eval/EVAL_GUIDELINE.md`](https://github.com/DDMAL/SESEMMI/blob/main/eval/EVAL_GUIDELINE.md)

See [[NL2SPARQL Overview]] for how these fit together. A separate, larger benchmark set was compiled for two studies — the 2025 LLM4MA study and the 2026 DLfM study — and is recorded in [this Google Sheet](https://docs.google.com/spreadsheets/d/1bN7N1zkJE-s-JqUNECap6FgMBYGZy8iJIBxan_cP084/edit?usp=sharing).

## Natural-language query ideas

Questions that either span multiple databases or offer search the original source doesn't — the kind of thing LinkedMusic exists to answer. Phrasing them requires no technical background.

| Query | Notes |
| --- | --- |
| Give me a list of Sessions that took place in Greece. | As of 16 June 2025, The Session does not support location-based queries. Filtering sessions by the keyword 'Greece' also returns sessions in the USA and Austria. |
| Find all album cover arts for albums released in 1959 that were released by surf rock bands. | Cover Art Archive + MusicBrainz (and others) |
| Return all Proper chants composed in Southern France that are in mixolydian mode. | The LLM may have to clarify the definition of 'Southern France'. |
| Are there manuscripts on DIAMM and Cantus Database? | DIAMM + Cantus DB |
| What genres are on Cantus Database as well as DIAMM? | DIAMM considers a number of things genres that CDB doesn't, or that are folded specifically under another CDB genre (e.g. propers). |
| What items from [Seville/Spain] are affiliated with women? | e.g. nunnery, scribe, matroness |
| What items in DIAMM and Cantus DB are related in any way to [place]? | Will net origin, holding, transmission, selling, etc. |
| What items have external links on both databases? What items have IIIF manifests? | Not all pages have both. |
| Find recordings of advent chants. | Cantus DB + MusicBrainz |
| Find recordings of compositions by female composers. | RISM + MusicBrainz |
| Find compositions that were published in one country and recorded in another. | RISM + MusicBrainz |
| Find chants, the location of their source, and a recording. | Cantus DB + Wikidata + MusicBrainz |
| Find RISM sources from eastern Asia. | RISM + Wikidata |
| In RISM, find the number of sources from south of the equator. | RISM + Wikidata |
