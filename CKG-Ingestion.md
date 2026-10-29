# Ingesting the Culture Knowledge Graph into LinkedMusic

This page documents how the LinkedMusic data lake ingests the NFDI4Culture **Culture Knowledge Graph (CKG)** — the base dataset of the [HERMES Data Challenge 2026 — From Notes to Nodes](https://hermes-hub.de/forschen/datachallenges/challenges/challenge-2026.html). Three CKG feeds are ingested: **musiconn.performance**, **Detmolder Hoftheater**, and **APSearch**. The CKG's fourth music feed, RISM (`E5313`), is deliberately excluded here: LinkedMusic ingests RISM directly from its own source, so taking it from the CKG would duplicate it.

All code lives in the [linkedmusic-datalake repository](https://github.com/DDMAL/linkedmusic-datalake), one subproject per feed (`ckg-musiconn/`, `ckg-detmold/`, `ckg-apsearch/`) because each loads as its own Virtuoso named graph. The three subprojects share one pipeline (identical scripts taking a feed argument); each feed's `doc/data-model.md` records every mapping decision and every hand-verified Wikidata ID.

Codes like `E5320` are NFDI4Culture resource identifiers: every CKG feed — and every license and publisher it references — is a registered entity in the NFDI4Culture knowledge graph with such an `E…` ID.

## The three feeds at a glance

Counts in this page describe the historical ingestion, not new measurements.
The 20 October APSearch repair adds creation-period evidence and both year
bounds; its regenerated triple count is unknown until the stored snapshot is
available. See [[Preservation and Evaluation]] for implementation and deployment
status. The three converter/configuration copies remain identical.

| | musiconn.performance (`E5320`) | Detmolder Hoftheater (`E5305`) | APSearch (`E6304`) |
|---|---|---|---|
| CKG dump | 537 MB / ~3.0M triples | 5 MB / ~31k triples | 23 MB / ~129k triples |
| Records | 106,169 (65,359 events + 40,810 works) | 1,694 (all works) | 6,271 (all works) |
| Relations | person, organization, place, collection | person, place | none (media only) |
| Authority IDs | GND, VIAF | GND, VIAF, GeoNames | none in dump |
| Classifier | AAT (always present) | none (fallback typing) | CTO media class + AAT |
| LinkedMusic output | ~1.59M triples | ~14.8k triples | ~46.2k triples |
| `wdt:P2888` pivots | 14,165 | 588 | 3 |
| Named graph | `…/graphs/ckg-musiconn/` | `…/graphs/ckg-detmold/` | `…/graphs/ckg-apsearch/` |

(Named-graph IRIs are `https://linkedmusic.ca/graphs/ckg-<feed>/`.)

## Pipeline overview

The CKG is delivered RDF-native (per-feed N-Triples dumps), so there is no fetch/scrape step:

```
1. Preprocess    preprocess.py <feed>        normalize + build entity, classifier, content-URL indices
2. Crosswalk     build_crosswalk.py <feed>   authority IDs → Wikidata QIDs (batched SPARQL)
3. Residue       fetch_authority_names.py    GND/VIAF residue → preferred names (lobid.org)
                 fetch_viaf_fallback.py      VIAF → MusicBrainz URL lookup
                 wikidata_id_lookup.py       targeted Wikidata haswbstatement search
                 OpenRefine                  the final residue via name reconciliation
4. Convert       convert_to_rdf.py <feed>    NT → Turtle, two-pass streaming
5. Load          Virtuoso ld_dir             per-feed named graph
```

Preprocessing does three things the rest of the pipeline depends on:

- **Collapses CKG's reified blank nodes.** A musiconn record that has Beethoven as a related person does not link to a Beethoven URI directly — it links to a blank node carrying a GND URI, and that pattern repeats once per record reference (musiconn's 128,205 person links are 128,205 separate blank nodes). LinkedMusic avoids blank nodes, so preprocessing indexes every such bnode by its authority URI and the converter substitutes the URI on the way out. This eliminates blank nodes from the output and dedupes entities for free: those 128,205 person links collapse to 19,775 distinct person nodes.
- **Fixes a missing-underscore typo in the source.** musiconn's CKG dump contains 1,704 triples where the authority-identifier predicate `NFDI_0001006` is emitted as `NFDI0001006`. These are real authority links — without the repair they would be silently dropped.
- **Indexes the rest.** Record kind (Event vs Work), AAT/CTO classifiers, APSearch's content-URL chain through `schema:associatedMedia`, and the flat list of deduped authority IDs.

## Reconciliation strategy

The CKG carries external authority identifiers — GND, VIAF, GeoNames — but no Wikidata QIDs. The conventional LinkedMusic path to Wikidata — running preferred names through OpenRefine and human-vetting the suggestions — is fuzzy, label-based, and slow. We took a different path for the bulk of the work and fell back to OpenRefine only for the genuine residue.

### Deterministic crosswalk via Wikidata properties

Every authority scheme in the CKG has a published Wikidata property recording "this Wikidata item has external identifier X". We batch the deduped authority IDs (~33k for musiconn) into `VALUES` clauses and query the Wikidata Query Service:

```sparql
SELECT ?id ?qid WHERE {
  VALUES ?id { "118508288" "11850553X" "2007744-0" ... }
  ?qid wdt:P227 ?id .
}
```

| Authority | Wikidata property | Used for |
| --- | --- | --- |
| GND | `P227` | Persons, places, organizations |
| VIAF | `P214` | Persons, places, organizations |
| GeoNames | `P1566` | Places (Detmold only) |
| AAT | `P1014` | Record-type classifier resolution |

This approach matches explicit identifier statements rather than similarity
rankings. Reproducibility requires retaining the queried source version,
responses and crosswalk: live Wikidata can change. Identifier agreement still
requires review where sources conflict or refer to different entity levels.

Historical coverage on distinct authority IDs was **musiconn 61.9%** (GND
11,879/19,196; VIAF 8,719/14,108) and **Detmold 95.4%** (580/608). Link-weighted
musiconn rates were person 79%, location 54% and organization 48%. These are
reported linkage rates, not independently measured correctness. A missing
lookup result does not prove that the entity is absent from Wikidata: identifier
coverage, rank, endpoint behavior and source-model differences can affect it.

### Residue pipeline

For the residue (38% of musiconn distinct IDs, 5% of Detmold's; APSearch has no authorities) we want two things: a human-readable name so the node is not opaque in the graph, and one final attempt at a QID. Four techniques layered together:

1. **GND/VIAF → lobid.org.** Preferred names from the lobid JSON API. The VIAF API was defunct at ingestion time, so VIAF names come through lobid's `sameAs` index (lobid indexes VIAF URIs on the GND records that link them); as a side-effect, a VIAF URI whose GND twin is already in the crosswalk resolves to the same QID with no human pass.
2. **VIAF → MusicBrainz URL lookup.** MusicBrainz cross-links VIAF on its artists, labels, and places — this catches the well-known musicians lobid misses.
3. **Targeted Wikidata `haswbstatement` search.** The historical follow-up recovered about 1% of the residue missed by the bulk query. Unreturned entities remain unresolved; the lookup does not prove absence.
4. **OpenRefine name reconciliation** for what is left, with a human reviewing candidate QIDs. The ingestion gave ID matches precedence over name matches. Record conflicting candidates for independent review; an exact identifier string does not by itself verify identity.

The OpenRefine project for musiconn and Detmold is shared (one project, both feeds) because their residue overlaps heavily — the same minor 19th-century musicians and theatres.

### Faithfulness: the residue is kept, not dropped

A GND person with no resolved Wikidata match still becomes a node in the graph:

```turtle
<https://d-nb.info/gnd/119438932>
    rdf:type    lmckg:Person ;
    rdfs:label  "Heinrich Möller" .
    # no wdt:P2888 — no Wikidata match was resolved
```

The node has a stable IRI (the GND URI), a local class and a preferred name from
the residue fetch. It remains queryable and joins on its authority URI without
a resolved Wikidata bridge.

We preserve the distinctions supplied by the source. Generic musiconn person
links remain role-unspecified (see *Role-agnostic relations* below). APSearch's
January-1 components do not establish day precision, but different endpoint
years are supplied evidence. The repaired converter retains the original CTO
assertion and paired `xsd:gYear` bounds on a named observation. Discarding the
end year was conversion loss, repaired on 20 October.

## The local ontology and the `wdt:P2888` pivot

The output Turtle uses a small local namespace for record/entity types:

```
lmckg: = https://linkedmusic.ca/graphs/ckg/

lmckg:Event           # concert/performance record
lmckg:Work            # work / creative-work record
lmckg:Person
lmckg:Organization
lmckg:Place
lmckg:Collection
```

These local classes are not a competing taxonomy — every record also carries `wdt:P31` to a real Wikidata class — they are a query-side affordance: "give me all performance events" can filter `?r rdf:type lmckg:Event` directly against the Virtuoso store, without joining through `wdt:P31` or federating to Wikidata.

Existing mappings include temporal coverage → `wdt:P585`, part-of → `wdt:P361`,
publisher → `wdt:P123`, license → `wdt:P275` and content URL → `wdt:P953`.
Creation-period handling is feed-specific. APSearch now retains the CTO term
and full period evidence; `wdt:P571` is only a supported start-year projection.
The per-feed data-model contracts describe what each date means.

### Why the pivot pattern, not direct replacement

We faced two options for a reconciled entity. **Option A** — replace the authority URI with the QID: `<event> cto:CTO_0001009 wd:Q255`; the GND URI vanishes. **Option B** — keep the authority URI and bridge it via `wdt:P2888` ("exact match"):

```turtle
<event-iri> cto:CTO_0001009 <https://d-nb.info/gnd/118508288> .
<https://d-nb.info/gnd/118508288> wdt:P2888 wd:Q255 .
```

We chose Option B for four reasons:

1. **Faithfulness.** Option A asserts that *the Wikidata item* was the related person on this record. Option B asserts that *the GND entity* was — and separately that the GND entity corresponds to Q255. If Wikidata later merges or corrects Q255, the relation triple is unaffected: the pivot is a claim about identity, not about content.
2. **Residue uniformity.** A node with no Wikidata match cannot be Option-A-reconciled. Option B treats reconciled and unreconciled nodes the same: both have a local class and a label; the reconciled one additionally has a `P2888`. Queries scoping to "reconciled only" filter on `?n wdt:P2888 ?qid`; queries wanting everything ignore the pivot.
3. **Dedup falls out for free.** Records that reference the same person via separate bnodes all link to the same authority URI; the QID is asserted once, on that node.
4. **It is a supported LinkedMusic shape.** MusicBrainz and DIAMM also retain source nodes with P2888 matches. Other fields can directly target QIDs; [[Cross-Database Queries]] documents both forms and preserves their evidence.

The cost is one extra triple per reconciled node — ~14,756 across the three feeds, under 1% overhead.

### Record typing

Every record carries two type assertions: the local class for cheap kind-filtering and a `wdt:P31` Wikidata class for federation. The Wikidata class comes from the AAT classifier where one exists, and from a feed-specific fallback otherwise:

| Feed | Source | Resulting `wdt:P31` | Why |
| --- | --- | --- | --- |
| musiconn | AAT classifier (always present) | `Q6942562` musical performance · `Q207628` composed musical work | Both resolve deterministically via `wdt:P1014` |
| Detmold | Fallback (no classifier) | `Q838948` work of art | Smallest verified `P279*` superclass of both `Q1344` opera and `Q25379` play — fits the heterogeneous opera/play repertoire without mis-typing either subset |
| APSearch | CTO media class + AAT | `Q3302947` audio recording · `Q478798` image · `Q30070675` video recording · `Q234460` text · fallback `Q17537576` creative work | Records are field/documentary recordings, not "work of art" |

Each hand-mapped QID was verified against Wikidata; the rationale and rejected alternatives are in each feed's `doc/data-model.md`.

### Role-agnostic relations

We keep the CKG backbone predicates verbatim (`cto:CTO_0001009` has related person, `…0001010` organization, `…0001011` location, `…0001019` item) rather than remapping them to specific Wikidata properties (`wdt:P175` performer, `wdt:P86` composer, …). The reason: the CKG's musiconn slice flattens roles — every person↔event link is "has related person" with no role qualifier, so remapping to `wdt:P86` would falsely assert "composer" for links that might be conductor links. This is a documented information loss in the CKG slice (musiconn's upstream API does expose roles), not a property of our pipeline.

## Per-feed specifics

### musiconn (`E5320`)

- **Source.** musiconn.performance, hosted by SLUB Dresden — a German concert-performance database covering several centuries of programmes.
- **Scale.** 106,169 records (65,359 events, 40,810 works), four relational backbones (person/organization/place/collection), GND + VIAF authorities.
- **Reconciliation.** Historical coverage: 61.9% of distinct authority IDs; re-weighted by links: person 79%, location 54%, organization 48%. The targeted ID-lookup pass left unresolved entities; it did not establish their absence from Wikidata.
- **Dates.** Uniform `YYYY-MM-DD` performance dates → `wdt:P585` as `xsd:date`.

### Detmold (`E5305`)

- **Source.** Hoftheater Detmold repertoire — court-theatre programmes, a heterogeneous mix of operas, spoken plays, and Singspiele.
- **Scale.** 1,694 records (all works, no events), collapsing to 570 distinct persons and 38 distinct places.
- **Reconciliation.** 95.4% (persons 95.8%, places 89.5%). Two places needed manual same-as additions — Zürich (`Q72`) and Hannover (`Q1715`) — because the source uses the GeoNames *populated-place* ID while Wikidata's `P1566` statement on those city items carries the *administrative-level* ID, so the bulk SPARQL returns nothing. Both were verified by inspecting GeoNames and Wikidata directly.
- **Typing.** No AAT classifier; every record gets the `Q838948` (work of art) fallback.
- **Dates.** Source `CTO_0001073` creation periods use the existing mixed-precision P571 conversion (`xsd:date`, `xsd:gYearMonth`, `xsd:gYear`). They do not independently establish a performance or composition date. The APSearch repair does not change Detmold's conversion; see `ckg-detmold/doc/data-model.md` for its limits.

### APSearch (`E6304`)

- **Source.** The inspected E6304 feed contains about 98.9% ELAR endangered-language documentation and 1.1% Staatliche Museen zu Berlin objects, with BBAW as publisher. Its title or media type does not establish Arabic language, vocals or a field-recording context for every item.
- **Scale.** 6,271 records (all works), no relational backbone — no person/place/organization relations and zero authority IDs in the CKG slice (depositors, speakers, and linguistic/geographic context live upstream in ELAR, which is access-walled). Reconciliation is therefore fully deterministic — media-class typing, AAT classifiers, license/publisher pivots — with no OpenRefine pass.
- **Content URLs.** 3,783 records carry a `wdt:P953` URL (3,711 ELAR handles + 72 Staatliche Museen zu Berlin asset URLs). These sit on a `schema:associatedMedia` blank node in the source; preprocessing joins the chain and the converter emits `<record> wdt:P953 <url>` directly.
- **Dates.** The historical profile recorded 4,214 values, including 128 multi-year ranges. The repaired converter retains the original assertion, paired year bounds, parse status and review flags. Supported ordered periods additionally project their start year to P571. Malformed/reversed values retain evidence without that projection; `9009` is retained and flagged. Use paired bounds for overlap queries. See `ckg-apsearch/doc/creation-period-preservation.md` and its query.
- **Licenses/publisher.** Three `wdt:P2888` pivots: CC BY 4.0 (`Q20007257`), CC BY-SA 4.0 (`Q18199165`), and BBAW (`Q219989`). The majority license URI, `www.elararchive.org/legal` (5,617 records), is ELAR's custom access terms and has no Wikidata item — it is kept as residue rather than force-matched.

## Verification

For each chosen snapshot, check that output parses, contains zero blank nodes
and preserves expected source entities, relations and reconciliation targets.
Compare counts to that snapshot, not fixed historical totals. APSearch also
writes a creation-period audit with counts, review flags and file hashes.
The converter reports and drops unknown predicates; it does not stop on every
unmapped term. Inspect its summary and trace those omissions before accepting
output. Run the offline checks from [[Preservation and Evaluation]] before
staging a regenerated graph.

The historical combined CKG output was **~1.65M Turtle triples** across three
named graphs, with P2888 links where the pipeline resolved matches. This is not
a current production measurement. APSearch's repaired output has not been
regenerated from the stored dump or deployed by this work; musiconn and Detmold
retain their existing conversion behavior.

## Glossary

| Term | Stands for | Used for |
| --- | --- | --- |
| CKG | Culture Knowledge Graph (NFDI4Culture) | The challenge's base dataset |
| CTO | Culture Triple Ontology (NFDI4Culture) | The vocabulary the CKG re-models its sources into |
| NFDIcore | NFDI core ontology | The upper ontology CTO sits on |
| GND | Integrated Authority File (Deutsche Nationalbibliothek) | Person/place/organization IDs (`d-nb.info/gnd/…`), Wikidata `P227` |
| VIAF | Virtual International Authority File | Person/place/organization IDs (`viaf.org/viaf/…`), Wikidata `P214` |
| GeoNames | Geographic names database | Place IDs (`sws.geonames.org/…`), Wikidata `P1566` |
| AAT | Getty Art & Architecture Thesaurus | Record-type classifiers, Wikidata `P1014` |
| QID | Wikidata item identifier (`Qnnnn`) | The canonical identifier we bridge to |
| `wdt:P31` | "instance of" | Class assertion on records |
| `wdt:P2888` | "exact match" | The bridge from an authority-URI node to a Wikidata QID |
