## Completed Work

A visualization of the current complete LinkedMusic data lake ontology can be found [here](https://github.com/DDMAL/linkedmusic-datalake/wiki/The-Full-LinkedMusic-Data-Lake-Ontology).

As of 21 June 2026, we have finished ingesting the following databases to the LinkedMusic data lake, a total of 386,272,871 RDF triples:
> Note: As our workflow becomes more streamlined, these databases would benefit from additional passes of the [full ingestion pipeline](https://github.com/DDMAL/linkedmusic-datalake/wiki/Current-Pipeline-for-Adding-a-New-Dataset)

* [**MusicBrainz**](https://musicbrainz.org/) - an open music encyclopedia that provides extensive music metadata and serves as a universal reference for music identification
  * 355,541,533 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#musicbrainz)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/musicbrainz)

* [**DIAMM**](https://www.diamm.ac.uk/) - an archive of digital images of European medieval manuscripts
  * 483,631 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#diamm)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/diamm)

* [**The Session**](https://thesession.org/) - a community website dedicated to Irish traditional music
  * 1,052,162 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-session)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/thesession)

* [**The Global Jukebox**](https://theglobaljukebox.org/) - a website focusing on traditional folk, indigenous, and popular songs from around the world
  * 110,044 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-global-jukebox)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/theglobaljukebox)

* [**Dig That Lick 1000**](https://dig-that-lick.eecs.qmul.ac.uk/) - a project the extracts and analyses solos from jazz performances
  * 13,756 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#dig-that-lick)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/dtl)

* [**CantusDB**](https://cantusdatabase.org/) - a repository of Latin chants found in medieval manuscripts and early printed books
  * 3,570,624 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#cantus-db)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/cantus)

* [**RISM**](https://rism.info/) - an international collaborative database that catalogues historical musical sources
  * 22,927,598 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#rism)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/rism)

* [**University of Tennessee Song Index**](https://databases.lib.utk.edu/songdb/) - a song database providing access to about 50,000 songs in more than 1,500 published song anthologies owned by the George F. DeVine Music Library at the University of Tennessee
  * 637,796 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#utsi--university-of-tennessee-song-index)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/utsi)

* **[Cantus Index](https://cantusindex.org/)** - a searchable database of chant melodies and texts used in medieval liturgical manuscripts
  * 267,931 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#cantus-index)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/cantusindex)

* **[Weimar Jazz Database](https://jazzomat.hfm-weimar.de/dbformat/dboverview.html)** - a collection of jazz solo transcriptions with detailed musical analysis and metadata
  * 7,932 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#weimar-jazz-database)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/wjazzd)

* **[SIMSSA DB](https://simssadb.music.mcgill.ca/)** - a database of musical scores and performances developed at McGill University's SIMSSA project
  * 10,173 RDF triples
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#simssa-db)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/simssa)

* **[APSearch (Arab Phonogram Search)](https://apsearch.org/)** - via the NFDI4Culture [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html); an aggregator and search portal for Arabic phonogram recordings, published by the Berlin-Brandenburgische Akademie der Wissenschaften
  * 46,203 RDF triples
  * Graph IRI: `<https://linkedmusic.ca/graphs/ckg-apsearch/>`
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-apsearch)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/ckg-apsearch)

* **Detmolder Hoftheater** - via the NFDI4Culture [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html); historical performance data from the Detmold Court Theatre
  * 14,835 RDF triples
  * Graph IRI: `<https://linkedmusic.ca/graphs/ckg-detmold/>`
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-detmolder-hoftheater)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/ckg-detmold)

* **[musiconn.performance](https://performance.musiconn.de/)** - via the NFDI4Culture [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html); a research database for music performance history
  * 1,588,653 RDF triples
  * Graph IRI: `<https://linkedmusic.ca/graphs/ckg-musiconn/>`
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-musiconnperformance)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/ckg-musiconn)

## Datasets in-progress

* [**Renaissance Liturgical Imprints: A Census**](https://quod.lib.umich.edu/r/relics/)

* [**AcousticBrainz**](https://acousticbrainz.org/) - a collection of acoustic information from music recordings between 2015 and 2022, providing insights into spectral data, genres, moods, keys, and scales.
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/acousticbrainz/acousticbrainz)

## Datasets to ingest in the near future

* [**CritiqueBrainz**](https://critiquebrainz.org/)
* [**ListenBrainz**](https://listenbrainz.org/)
* [**Cover Art Archive**](https://coverartarchive.org/)
* [**Digital Analysis of Chant Transmission**](https://dact-chant.ca/)
* [**Printed Sacred Music Database**](http://www.printed-sacred-music.org/)
* ESEA (East-and-Southeast-Asian) & Chinese (Traditional) Music Instrument - located in the [store](https://github.com/DDMAL/linkedmusic-datalake/wiki/Backing-Up-Data)

## Additional tasks
1. Improve the natural-language-to-SPARQL tool (SESEMMI), live at [https://sesemmi.linkedmusic.ca/](https://sesemmi.linkedmusic.ca/)
  - See [[NL2SPARQL Overview]] for the live system, and [[NLQ2SPARQL Design Rationale]] for the query-generation conventions
  - Refer to [[Sample LinkedMusic Queries]] for queries across our four benchmark challenges used in testing
  - Refer to [[NLQ2SPARQL]] for the earlier GPT-3.5 trial
2. Upload new entities and properties to Wikidata
  - Refer to [[Wikidata Uploading (Feast Day Project)]] for our current approach to uploading Wikidata, starting with Feasts
  - Refer to [[Wikidata: Things we should add]] for other categories of items that would be useful for our purposes if they were on Wikidata
    > Note: Dataset-specific documentation may have a partial list of specific items missing from Wikidata