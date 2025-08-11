## What is LinkedMusic?

Welcome to the Wiki for [**LinkedMusic**](https://linkedmusic.ca/), an open-source platform that combines detailed music metadata from many different databases into one searchable graph. It collects information about musical works, performances, recordings, composers, performers, and much more from various online databases and converts them into a unified RDF-based structure. This means you can access and explore relationships, history, and annotations across all these sources through a single endpoint.

We source data from music-related databases whose topics range from Irish traditional music to jazz solos to medieval chant manuscripts. To link our data, we reconcile entities to [**Wikidata**](https://www.wikidata.org/wiki/Wikidata:Main_Page) using [**OpenRefine**](https://openrefine.org/). Finally, all reconciled RDF data is loaded into a [**Virtuoso**](https://virtuoso.openlinksw.com/) quad store, providing robust SPARQL querying performance and graph management. Eventually, this graph will be queried using a Large Language Model-based (LLM) interface, which will convert user inputs to a SPARQL query.

There is a production Virtuoso server running at [https://virtuoso.simssa.ca/](https://virtuoso.simssa.ca/) and a staging server at [https://virtuoso.staging.simssa.ca/](https://virtuoso.staging.simssa.ca/). A [McGill VPN](https://www.mcgill.ca/it/files/it/channels/attach/working_remotely_setup_guide.pdf) is required to access the site remotely.

## Why LinkedMusic?

### The Challenge of Scattered Metadata

Today, music metadata is stored in over a hundred independent databases like [MusicBrainz](https://musicbrainz.org/), [RISM](https://rism.info/), [TheSession](https://thesession.org/), university archives, and more. Each system has its own set of fields, unique identifiers, and access methods. As a result, musicologists wanting to conduct in-depth research face a number of challenges:

* **Fragmented Research**: Scholars must switch between many interfaces and manually combine results to comprehensively study a single composer or piece.
* **Varying Standards**: Different naming conventions (e.g., “Mozart, W\.A.” vs. “Wolfgang Amadeus Mozart”) and data formats cause confusion and mismatches.
* **High Technical Barriers**: Using SPARQL, parsing APIs, and handling bulk data dumps requires advanced technical skills.
* **Custom Pipelines**: Comparing data across sources often needs custom scripts for each pair of databases, making large-scale analysis difficult.

### Our Solution

Our methodology embraces a flexible, linked‑data‑driven data lake architecture:

* **Data Ingestion**: We import complete metadata dumps and API feeds for each source into a Virtuoso‑based RDF data lake.
* **Robust Entity Reconciliation**: Entities are semi‑automatically aligned to Wikidata using OpenRefine reconciliation services. Each canonical URI retains provenance metadata for auditability.
* **Federated Indexing with SESEMMI**: While currently not yet implemented, the reconciled RDF graphs will be indexed in SESEMMI, our open‑source metasearch engine—enabling simultaneous, federated searches across LinkedMusic and external SPARQL endpoints.
* **Natural‑Language Query Layer**: We will also use large language models to translate user inputs into SPARQL queries, supporting multilingual, culturally sensitive search and eliminating barriers for non‑technical users.

### Benefits for Researchers

* **Comprehensive Coverage**: Centralized access to metadata from hundreds of heterogeneous databases.
* **Data Quality & Provenance**: Stable URIs and reconciliation audit trails ensure high‑fidelity, reproducible research.
* **Inclusive & Multilingual Search**: Natural‑language queries combined with multilingual term mapping support culturally nuanced exploration.
* **Scalable Extensibility**: New databases can be integrated with minimal configuration, allowing the graph to evolve alongside research needs.

With LinkedMusic, musicologists, librarians, and developers gain a unified, transparent, and user‑friendly environment for comprehensive metadata exploration and analysis.

## Completed Work

A visualization of the current complete LinkedMusic data lake ontology can be found [here](https://github.com/DDMAL/linkedmusic-datalake/wiki/The-Full-LinkedMusic-Data-Lake-Ontology).

As of 11 August 2025, we have finished ingesting the following databases to the LinkedMusic data lake:
* [**MusicBrainz**](https://musicbrainz.org/)
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#musicbrainz)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/musicbrainz/README.md)
* [**DIAMM**](https://www.diamm.ac.uk/)
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#diamm)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/diamm/README.md)
* [**The Session**](https://thesession.org/)
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-session)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/thesession/README.md)
* [**The Global Jukebox**](https://theglobaljukebox.org/)
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-global-jukebox)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/theglobaljukebox/reconcile_procedures.md)
* [**Dig That Lick 1000**](https://dig-that-lick.eecs.qmul.ac.uk/)
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#dig-that-lick)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/digthatlick-reconciliation/doc/digthatlick/documentation_draft.md)

In-progress:
* [**RISM**](https://rism.info/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/rism/README.md)
* [**SIMSSA Database**](https://db.simssa.ca/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/simssa#readme)
* [**CantusDB**](https://cantusdatabase.org/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/cantus/README.md)

Near future:
* [**Weimar Jazz Database**](https://jazzomat.hfm-weimar.de/dbformat/dboverview.html)
* [**AcousticBrainz**](https://acousticbrainz.org/)
* [**CritiqueBrainz**](https://critiquebrainz.org/)
* [**ListenBrainz**](https://listenbrainz.org/)
* [**Cover Art Archive**](https://coverartarchive.org/)
* [**Digital Analysis of Chant Transmission**](https://dact-chant.ca/)
* [**Printed Sacred Music Database**](http://www.printed-sacred-music.org/)
* [**Renaissance Liturgical Imprints: A Census**](https://quod.lib.umich.edu/r/relics/)

For a more detailed outline of future work, see the [Future Work](https://github.com/DDMAL/linkedmusic-datalake/wiki/Future-Work) Wiki page.
