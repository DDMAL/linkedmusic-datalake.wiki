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

## Wiki Table of Contents

This Wiki contains information regarding the tools and workflow of the LinkedMusic project and how we source, process, and ingest data into Virtuoso:

Data Ingestion:
* [**Backing Up Data**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Backing-Up-Data): how to back up Virtuoso data with Arbutus
* [**Data Reconciliation Guidelines**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Data-Reconciliation-Guidelines): guidelines for reconciling imported data with Wikidata
* [**RDF Conversion Guidelines**](https://github.com/DDMAL/linkedmusic-datalake/wiki/RDF-Conversion-Guidelines): guidelines for determining relationships between entities and selecting appropriate properties

Querying (NLQ2SPARQL):
* [**List of Prefixes for SPARQL Queries**](https://github.com/DDMAL/linkedmusic-datalake/wiki/List-of-Prefixes-for-SPARQL-Queries)
* [**Sample LinkedMusic Queries**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Sample-LinkedMusic-Queries): benchmark queries for testing the NLQ2SPARQL process
* [**How to Query Across Different Databases Using SPARQL**](https://github.com/DDMAL/linkedmusic-datalake/wiki/How-to-Query-across-different-Databases(Different-RDF-Data-Source))
* [**NLQ2SPARQL**](https://github.com/DDMAL/linkedmusic-datalake/wiki/NLQ2SPARQL): information about NLQ2SPARQL, which aims to enable large language models (LLMs) to create a SPARQL query when given a natural language query (musicological question)
* [**NLQ2SPARQL Q&A**](https://github.com/DDMAL/linkedmusic-datalake/wiki/NLQ2SPARQL-Q&A-(Unfinished)): similar as above

Virtuoso:
* [**Accessing the Virtuoso SPARQL Endpoint**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Accessing-the-Virtuoso-SPARQL-Endpoint): how to run SPARQL queries for our Virtuoso graph database
* [**Exporting an RDF Graph from Virtuoso**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Exporting-an-RDF-Graph-from-Virtuoso)
* [**How to SSH into Virtuoso**](https://github.com/DDMAL/linkedmusic-datalake/wiki/How-to-SSH-into-Virtuoso)
* [**Importing Data to Virtuoso**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Importing-Data-to-Virtuoso)
* [**ISQL (Virtuoso)**](https://github.com/DDMAL/linkedmusic-datalake/wiki/ISQL-(Virtuoso)): information about ISQL, which allows you to run SQL and SPARQL queries for Virtuoso through the command line
* [**Virtuoso Setup Guide**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide): how to set up a new Virtuoso instance
* [**Visualizing the Graph Relationships**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Visualizing-the-Graph-Relationships): how to create the visualizations the graph relationship images
* [**Working with Virtuoso**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Working-with-Virtuoso): miscellaneous advice for using Virtuoso

Other:
* [**Future Work**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Future-Work)
* [**Wikidata Uploading (Feast Day Project)**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Wikidata-Uploading-(Feast-Day-Project)):
* [**Wikidata: Things we should add**](https://github.com/DDMAL/linkedmusic-datalake/wiki/Wikidata:-Things-we-should-add): a list of entities that could be added to Wikidata

## Completed Work

As of 11 August 2025, we have finished reconciling the following databases to Wikidata:
* [**MusicBrainz**](https://musicbrainz.org/)
* [**DIAMM**](https://www.diamm.ac.uk/)
* [**The Session**](https://thesession.org/)
* [**The Global Jukebox**](https://theglobaljukebox.org/)
* [**Dig That Lick 1000**](https://dig-that-lick.eecs.qmul.ac.uk/)

In-progress:
* [**RISM**](https://rism.info/)
* [**SIMSSA Database**](https://db.simssa.ca/)
* [**CantusDB**](https://cantusdatabase.org/)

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
