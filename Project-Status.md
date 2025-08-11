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

## In-progress

* [**RISM**](https://rism.info/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/rism/README.md)
* [**SIMSSA Database**](https://db.simssa.ca/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc/simssa#readme)
* [**CantusDB**](https://cantusdatabase.org/)
  * [documentation](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/cantus/README.md)

## Near future

* [**Weimar Jazz Database**](https://jazzomat.hfm-weimar.de/dbformat/dboverview.html)
* [**AcousticBrainz**](https://acousticbrainz.org/)
* [**CritiqueBrainz**](https://critiquebrainz.org/)
* [**ListenBrainz**](https://listenbrainz.org/)
* [**Cover Art Archive**](https://coverartarchive.org/)
* [**Digital Analysis of Chant Transmission**](https://dact-chant.ca/)
* [**Printed Sacred Music Database**](http://www.printed-sacred-music.org/)
* [**Renaissance Liturgical Imprints: A Census**](https://quod.lib.umich.edu/r/relics/)

Additionally, we have the following tasks:
* Develop the NLQ2SPARQL tool (SESEMMI)
* Develop the front end for LinkedMusic

Some ideas (from Van, Jan 2024):
1. Instead of having to flatten and restructure the database to nested JSON-LD, explore the possibility of relational JSON-LD where each Entity in the relational source database gets their own JSON-LD, and Virtuoso will be in charge of grouping and connecting entities together. See more on what I did with SIMSSADB

2. Test using Virtuoso as a search engine. You can use Virtuoso's API endpoints or SPARQL endpoints and combine them with another searching method/front end