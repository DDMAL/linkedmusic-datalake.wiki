Future databases:
* [**SIMSSA Database**](https://db.simssa.ca/)
* [**CantusDB**](https://cantusdatabase.org/)
* [**Weimar Jazz Database**](https://jazzomat.hfm-weimar.de/dbformat/dboverview.html)
* [**AcousticBrainz**](https://acousticbrainz.org/)
* [**CritiqueBrainz**](https://critiquebrainz.org/)
* [**ListenBrainz**](https://listenbrainz.org/)
* [**Cover Art Archive**](https://coverartarchive.org/)
* [**Digital Analysis of Chant Transmission**](https://dact-chant.ca/)
* [**Printed Sacred Music Database**](http://www.printed-sacred-music.org/)
* [**Renaissance Liturgical Imprints: A Census**](https://quod.lib.umich.edu/r/relics/)

Additionally, we have the following tasks:
* Store data in Virtuoso and write the corresponding documentation
* Develop the NLQ2SPARQL tool (SESEMMI)

Some ideas (from Van, Jan 2024):
1. Instead of having to flatten and restructure the database to nested JSON-LD, explore the possibility of relational JSON-LD where each Entity in the relational source database gets their own JSON-LD, and Virtuoso will be in charge of grouping and connecting entities together. See more on what I did with SIMSSADB

2. Test using Virtuoso as a search engine. You can use Virtuoso's API endpoints or SPARQL endpoints and combine them with another searching method/front end

