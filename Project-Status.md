## Completed Work

A visualization of the current complete LinkedMusic data lake ontology can be found [here](https://github.com/DDMAL/linkedmusic-datalake/wiki/The-Full-LinkedMusic-Data-Lake-Ontology).

As of 11 August 2025, we have finished ingesting the following databases to the LinkedMusic data lake:
> Note: As our workflow becomes more streamlined, these databases would benefit from additional passes of the [full ingestion pipeline](https://github.com/DDMAL/linkedmusic-datalake/wiki/Current-Pipeline-for-Adding-a-New-Dataset)

* [**MusicBrainz**](https://musicbrainz.org/) - an open music encyclopedia that provides extensive music metadata and serves as a universal reference for music identification
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#musicbrainz)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/musicbrainz)

* [**DIAMM**](https://www.diamm.ac.uk/) - an archive of digital images of European medieval manuscripts
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#diamm)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/diamm)

* [**The Session**](https://thesession.org/) - a community website dedicated to Irish traditional music
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-session)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/thesession)

* [**The Global Jukebox**](https://theglobaljukebox.org/) - a website focusing on traditional folk, indigenous, and popular songs from around the world
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#the-global-jukebox)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/theglobaljukebox)

* [**Dig That Lick 1000**](https://dig-that-lick.eecs.qmul.ac.uk/) - a project the extracts and analyses solos from jazz performances
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph#dig-that-lick)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/digthatlick-reconciliation/doc/digthatlick/documentation_draft.md)

* [**CantusDB**](https://cantusdatabase.org/) - a repository of Latin chants found in medieval manuscripts and early printed books
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#graph-visual-5)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/cantus)

* [**RISM**](https://rism.info/) - an international collaborative database that catalogues historical musical sources
  * [visualization](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#graph-visual-6)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/rism)

## Datasets in-progress

* [**SIMSSA Database**](https://db.simssa.ca/) - a discovery tool for symbolic music files (MEI, Kern, MusicXML, MIDI)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/simssa)

* [**Cantus Index**](https://cantusindex.org/) - a catalogue of liturgical chant texts and melodies
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/issue-%23379/doc/cantus_index)

* [**AcousticBrainz**](https://acousticbrainz.org/) - a collection of acoustic information from music recordings between 2015 and 2022, providing insights into spectral data, genres, moods, keys, and scales.
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/acousticbrainz/doc/acousticbrainz)

* ESEA (East-and-Southeast-Asian) & Chinese (Traditional) Music Instrument
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/data/ESEA(East-and-Southeast-Asian)TraditionalMusicInstrument)

## Datasets to ingest in the near future

* [**Weimar Jazz Database**](https://jazzomat.hfm-weimar.de/dbformat/dboverview.html)
* [**AcousticBrainz**](https://acousticbrainz.org/)
* [**CritiqueBrainz**](https://critiquebrainz.org/)
* [**ListenBrainz**](https://listenbrainz.org/)
* [**Cover Art Archive**](https://coverartarchive.org/)
* [**Digital Analysis of Chant Transmission**](https://dact-chant.ca/)
* [**Printed Sacred Music Database**](http://www.printed-sacred-music.org/)
* [**Renaissance Liturgical Imprints: A Census**](https://quod.lib.umich.edu/r/relics/)

## ArchiveForReconciledEntries

In terms of reconciliation, OpenRefine primarily automate the matching of property values. However, perfect matches on Wikidata are not always guaranteed. To address this, we have been creating the "archive", storing those manually reconciled entries. This shared resource ensures that previously verified mappings can be reused, saving time and effort.

## Additional tasks
1. Develop the NLQ2SPARQL tool (SESEMMI)
  - [[NLQ2SPARQL Context]] contains the currently used context when testing LLM SPARQL query generation
  - Refer to [[Sample LinkedMusic Queries]] for queries across our four benchmark challenges used in testing
  - Refer to [[NLQ2SPARQL]] and [[NLQ2SPARQL Q&A (Unfinished)]] for previous work
2. Upload new entities and properties to Wikidata
  - Refer to [[Wikidata Uploading (Feast Day Project)]] for our current approach to uploading Wikidata, starting with Feasts
  - Refer to [[Wikidata: Things we should add]] for other categories of items that would be useful for our purposes if they were on Wikidata
    > Note: Dataset-specific documentation may have a partial list of specific items missing from Wikidata
3. Develop the front end for LinkedMusic

## Miscellaneous

Some ideas (from Van, Jan 2024):
1. Instead of having to flatten and restructure the database to nested JSON-LD, explore the possibility of relational JSON-LD where each Entity in the relational source database gets their own JSON-LD, and Virtuoso will be in charge of grouping and connecting entities together. See more on what I did with SIMSSADB in the [jsonld_approach folder](https://github.com/DDMAL/linkedmusic-datalake/tree/main/jsonld_approach).

2. Test using Virtuoso as a search engine. You can use Virtuoso's API endpoints or SPARQL endpoints and combine them with another searching method/front end