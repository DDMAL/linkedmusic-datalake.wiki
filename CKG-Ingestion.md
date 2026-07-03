# Ingesting the Culture Knowledge Graph into LinkedMusic

This page documents how the LinkedMusic data lake ingests the NFDI4Culture **Culture Knowledge Graph (CKG)** — the base dataset of the [HERMES Data Challenge 2026 — From Notes to Nodes](https://hermes-hub.de/forschen/datachallenges/challenges/challenge-2026.html). Three CKG feeds are ingested: **musiconn.performance**, **Detmolder Hoftheater**, and **APSearch**. The CKG's fourth music feed, RISM (`E5313`), is deliberately excluded here: LinkedMusic ingests RISM directly from its own source, so taking it from the CKG would duplicate it.

All code lives in the [linkedmusic-datalake repository](https://github.com/DDMAL/linkedmusic-datalake), one subproject per feed (`ckg-musiconn/`, `ckg-detmold/`, `ckg-apsearch/`) because each loads as its own Virtuoso named graph. The three subprojects share one pipeline (identical scripts taking a feed argument); each feed's `doc/data-model.md` records every mapping decision and every hand-verified Wikidata ID.

Codes like `E5320` are NFDI4Culture resource identifiers: every CKG feed — and every license and publisher it references — is a registered entity in the NFDI4Culture knowledge graph with such an `E…` ID.

## The three feeds at a glance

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

This approach is **deterministic** (every match is a Wikidata statement, not a similarity ranking — reproducible on re-run), **batchable** (the full musiconn crosswalk takes minutes against the public endpoint; the other feeds take seconds), and **automatable** (re-running on a future CKG update costs only the script runtime, no human pass).

Coverage on distinct authority IDs: **musiconn 61.9%** (GND 11,879/19,196; VIAF 8,719/14,108), **Detmold 95.4%** (580/608). Two notes on interpretation. First, the 62% on musiconn is a property of the data, not a pipeline limitation: the residue is genuinely absent from Wikidata — small ensembles, obscure venues, minor 19th-century composers that have GND/VIAF records but no Wikidata item. Second, weighted by *links* rather than distinct IDs the rate is higher, because popular composers reconcile better than minor venues: person 79%, location 54%, organization 48%.

### Residue pipeline

For the residue (38% of musiconn distinct IDs, 5% of Detmold's; APSearch has no authorities) we want two things: a human-readable name so the node is not opaque in the graph, and one final attempt at a QID. Four techniques layered together:

1. **GND/VIAF → lobid.org.** Preferred names from the lobid JSON API. The VIAF API was defunct at ingestion time, so VIAF names come through lobid's `sameAs` index (lobid indexes VIAF URIs on the GND records that link them); as a side-effect, a VIAF URI whose GND twin is already in the crosswalk resolves to the same QID with no human pass.
2. **VIAF → MusicBrainz URL lookup.** MusicBrainz cross-links VIAF on its artists, labels, and places — this catches the well-known musicians lobid misses.
3. **Targeted Wikidata `haswbstatement` search.** CirrusSearch indexes property statements regardless of statement rank, so it catches items the bulk SPARQL pattern misses. It recovered ~1% of the residue — consistent with the claim that the remainder is genuinely off Wikidata.
4. **OpenRefine name reconciliation** for what is left, with a human reviewing candidate QIDs. Throughout, ID matching takes priority over name matching on conflict: names are namesake-prone for niche German data (two 19th-century theatre managers can share a surname); IDs are structurally certain.

The OpenRefine project for musiconn and Detmold is shared (one project, both feeds) because their residue overlaps heavily — the same minor 19th-century musicians and theatres.

### Faithfulness: the residue is kept, not dropped

A GND person who is not on Wikidata still becomes a first-class node in the graph:

```turtle
<https://d-nb.info/gnd/119438932>
    rdf:type    lmckg:Person ;
    rdfs:label  "Heinrich Möller" .
    # no wdt:P2888 — this person is not in Wikidata
```

The node has a stable IRI (the GND URI), a local class, and a preferred name from the residue fetch. It is queryable and it joins on its authority URI. The only thing it lacks is the Wikidata bridge — because Wikidata has no corresponding item.

We also do not invent data the source does not have. The musiconn slice flattens performer/composer/conductor roles into a single "has related person" predicate, and we keep the predicate honest about what the source says (see *Role-agnostic relations* below). APSearch's date intervals are January-1 placeholders, not authored ranges, so we coerce them to `xsd:gYear` rather than asserting end-times the source did not author.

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

Where a CKG predicate has a faithful Wikidata equivalent, it is remapped: temporal coverage → `wdt:P585`, creation period → `wdt:P571`, part-of → `wdt:P361`, publisher → `wdt:P123`, license → `wdt:P275`, content URL → `wdt:P953`.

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
4. **It is the existing LinkedMusic shape.** Other subprojects (MusicBrainz, DIAMM) already use the "authority-URI node + `wdt:P2888` → QID" pattern, so the data lake presents one consistent pattern.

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
- **Reconciliation.** 61.9% of distinct authority IDs; re-weighted by links: person 79%, location 54%, organization 48%. The residue was verified absent from Wikidata via the targeted ID-lookup pass.
- **Dates.** Uniform `YYYY-MM-DD` performance dates → `wdt:P585` as `xsd:date`.

### Detmold (`E5305`)

- **Source.** Hoftheater Detmold repertoire — court-theatre programmes, a heterogeneous mix of operas, spoken plays, and Singspiele.
- **Scale.** 1,694 records (all works, no events), collapsing to 570 distinct persons and 38 distinct places.
- **Reconciliation.** 95.4% (persons 95.8%, places 89.5%). Two places needed manual same-as additions — Zürich (`Q72`) and Hannover (`Q1715`) — because the source uses the GeoNames *populated-place* ID while Wikidata's `P1566` statement on those city items carries the *administrative-level* ID, so the bulk SPARQL returns nothing. Both were verified by inspecting GeoNames and Wikidata directly.
- **Typing.** No AAT classifier; every record gets the `Q838948` (work of art) fallback.
- **Dates.** `schema:DateTime` intervals; precision derived from span (`xsd:date` for same-day, `xsd:gYearMonth` for a full month, `xsd:gYear` for a full year) → `wdt:P571`.

### APSearch (`E6304`)

- **Source.** Arab Phonogram Search — an aggregator for Arabic phonogram recordings (audio/image/video/text), published by the Berlin-Brandenburg Academy of Sciences and Humanities (BBAW); the content itself is hosted at ELAR (Endangered Languages Archive).
- **Scale.** 6,271 records (all works), no relational backbone — no person/place/organization relations and zero authority IDs in the CKG slice (depositors, speakers, and linguistic/geographic context live upstream in ELAR, which is access-walled). Reconciliation is therefore fully deterministic — media-class typing, AAT classifiers, license/publisher pivots — with no OpenRefine pass.
- **Content URLs.** 3,783 records carry a `wdt:P953` URL (3,711 ELAR handles + 72 Staatliche Museen zu Berlin asset URLs). These sit on a `schema:associatedMedia` blank node in the source; preprocessing joins the chain and the converter emits `<record> wdt:P953 <url>` directly.
- **Dates.** All intervals are January-1 placeholders → `xsd:gYear` of the start year; the unauthored end-years of multi-year ranges are deliberately discarded.
- **Licenses/publisher.** Three `wdt:P2888` pivots: CC BY 4.0 (`Q20007257`), CC BY-SA 4.0 (`Q18199165`), and BBAW (`Q219989`). The majority license URI, `www.elararchive.org/legal` (5,617 records), is ELAR's custom access terms and has no Wikidata item — it is kept as residue rather than force-matched.

## Verification

Every feed's output is validated on conversion: it must contain zero blank nodes, parse cleanly through `rdflib`, and match the triple and pivot counts recorded in its `doc/data-model.md`. The converter also fails loud on any predicate it does not recognise, so a future CKG dump that introduces new vocabulary surfaces immediately instead of dropping triples silently.

The combined CKG contribution to the LinkedMusic Virtuoso instance is **~1.65M Turtle triples** across three named graphs — all stable IRIs, all bridged to Wikidata via `wdt:P2888` wherever Wikidata has a corresponding item, all queryable through the same SPARQL endpoint as the rest of the data lake.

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
