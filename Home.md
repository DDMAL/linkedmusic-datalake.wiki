# LinkedMusic Wiki

This is the developer guide for [**LinkedMusic**](https://linkedmusic.ca/). It includes how the data lake is built, operated, queried, and searched. Start with the orientation list below, or use the sidebar.

## What is LinkedMusic?

LinkedMusic is an open-source platform that combines detailed music metadata from many databases into one searchable graph. It collects information about musical works, performances, recordings, composers, and performers from sources ranging from Irish traditional music to jazz solos to medieval chant manuscripts, and converts it all into a unified RDF structure so you can explore relationships across every source through a single endpoint.

To link the data, we reconcile entities to [**Wikidata**](https://www.wikidata.org/) using [**OpenRefine**](https://openrefine.org/), convert the tabular data to [**RDF**](https://en.wikipedia.org/wiki/Resource_Description_Framework) with Python scripts, and load it into a [**Virtuoso**](https://virtuoso.openlinksw.com/) quad store. The production triplestore serves SPARQL at [https://virtuoso.simssa.ca/](https://virtuoso.simssa.ca/). Natural-language search is provided by **SESEMMI**, live at [https://sesemmi.linkedmusic.ca/](https://sesemmi.linkedmusic.ca/), which translates plain-language questions into SPARQL.

## Why LinkedMusic?

Music metadata is spread across hundreds of independent databases ([MusicBrainz](https://musicbrainz.org/), [RISM](https://rism.info/), [TheSession](https://thesession.org/), university archives, and more), each with its own fields, identifiers, and access methods. That fragmentation forces scholars to switch between interfaces, reconcile clashing naming conventions by hand, and write custom scripts to compare sources. LinkedMusic addresses this by ingesting each source into one RDF data lake, semi-automatically reconciling entities to Wikidata (with provenance preserved for auditability), and exposing everything through one SPARQL endpoint plus a natural-language layer so that new databases can be added with minimal configuration and researchers get comprehensive, reproducible, multilingual access.

## What's in this wiki

This wiki is organized by task. Here's where to start, organized by what you're trying to do:

- **Contributing a dataset**: the end-to-end ingestion pipeline (fetch → reconcile → RDF → load). Start at [[Current Pipeline for Adding a New Dataset]]; supporting guides cover [[Environment Setup|Virtual Environment Setup and Activation]], [[Data Reconciliation Guidelines]], and [[RDF Conversion Guidelines]].
- **Operating Virtuoso**: running the triplestore: [[Virtuoso Setup Guide]], [[Server Access]], [[Importing & Updating Data|Importing and Updating Data on Virtuoso]], backups, and restarts.
- **Querying the data lake**: [[Accessing the SPARQL Endpoint|Accessing the Virtuoso SPARQL Endpoint]], the [[prefixes & graph names|List of Prefixes for SPARQL Queries]], [[sample queries|Sample LinkedMusic Queries]], and [[Cross-Database Queries]].
- **Preservation and independent evaluation**: [[Preservation and Evaluation]] records the October converter repairs, offline validation, query compatibility and work awaiting source snapshots. Local code changes are separate from production deployment.
- **Ontology reference**: the [[full ontology|The Full LinkedMusic Data Lake Ontology]], the [[per-subgraph breakdown|LinkedMusic Ontology Separated by Subgraph]], and how to [[regenerate the visuals|Visualizing the Graph Relationships]].
- **Natural language → SPARQL**: [[NL2SPARQL Overview]] (the SESEMMI system) and its [[design rationale|NLQ2SPARQL Design Rationale]].
- **Wikidata contributions (future)**: planned upstream contributions: the [[Feast Day Project|Wikidata Uploading (Feast Day Project)]] and [[things we should add|Wikidata: Things we should add]].
- **[[Archive]]**

> For information about the databases ingested for the [2026 HERMES Data Challenge](https://hermes-hub.de/forschen/datachallenges/challenges/challenge-2026.html), see [[CKG Ingestion]].

---

*This wiki was edited mainly by Liam Pond, Linnea Kirby, and Junjun Cao.*
