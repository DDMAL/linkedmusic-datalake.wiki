
The following is a list of prefixes that can be used in SPARQL queries without needing to be explicitly defined. Virtuoso also has a list of standard RDF prefixes that aren't included in this list but that also don't need to be explicitly defined.

This records the existing prefix setup; it was not rechecked against the server
in the October documentation review. For reproducible queries, include explicit
`PREFIX` declarations. New MusicBrainz relationship, CKG period and DIAMM evidence
terms do not imply registered production prefixes or deployed graphs; see
[[Preservation and Evaluation]] and the dataset contracts for their namespaces.

One thing to keep in mind is that slashes (`/`) cannot be used with prefixes, so things like `diamm:archives/12` or `diamm/archives:12` are invalid.

For TheSession, URIs for tunebooks are of the form `https://thesession.org/members/{user_id}/sets/{set_id}`, thus making prefixes unusable for this entity type. Likewise, UTSI's song URIs are query-string identifiers of the form `https://databases.lib.utk.edu/songdb/songdb.php?word=0&title=…` and cannot be abbreviated with a prefix.

For instructions on how to add prefixes, see [this section](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide#1-add-namespace-prefixes-to-facilitate-sparql-queries) of the Virtuoso setup guide.

## Graph Names

The following prefixes may be used when selecting graphs to query within. Clicking a graph's name in the table jumps to its entity-specific prefixes further down this page.

Usage: When defining a graph in SPARQL using the `GRAPH` keyword, you may use a prefix instead of manually defining a graph.
For example:
```
SELECT DISTINCT ?s ?p ?o
WHERE {
  GRAPH ts: {
    ?s ?p ?o .
  }
}
LIMIT 100

```

| Database Name | Graph Prefix | Value |
| --- | --- | --- |
| [Cantus Database](#cantus-database) | `cdb:` | <https://linkedmusic.ca/graphs/cantusdb/> |
| [Cantus Index](#cantus-index) | `cantusindex:` | <https://linkedmusic.ca/graphs/cantusindex/> |
| [CKG: APSearch](#ckg-apsearch) | `apsearch:` | <https://linkedmusic.ca/graphs/ckg-apsearch/> |
| [CKG: Detmolder Hoftheater](#ckg-detmolder-hoftheater) | `detmold:` | <https://linkedmusic.ca/graphs/ckg-detmold/> |
| [CKG: musiconn.performance](#ckg-musiconnperformance) | `musiconn:` | <https://linkedmusic.ca/graphs/ckg-musiconn/> |
| [DIAMM](#diamm) | `diamm:` | <https://linkedmusic.ca/graphs/diamm/> |
| [Dig That Lick](#dig-that-lick) | `dtl:` | <https://linkedmusic.ca/graphs/dig-that-lick/> |
| [The Global Jukebox](#the-global-jukebox) | `gj:` | <https://linkedmusic.ca/graphs/theglobaljukebox/> |
| [MusicBrainz](#musicbrainz) | `mb:` | <https://linkedmusic.ca/graphs/musicbrainz/> |
| [RISM](#rism) | `rism:` | <https://linkedmusic.ca/graphs/rism/> |
| [The Session](#the-session) | `ts:` | <https://linkedmusic.ca/graphs/thesession/> |
| [SIMSSA DB](#simssa-db) | `simssa:` | <https://linkedmusic.ca/graphs/simssadb/> |
| [University of Tennessee Song Index](#university-of-tennessee-song-index) | `utsi:` | <https://linkedmusic.ca/graphs/utsi/> |
| [Weimar Jazz Database](#weimar-jazz-database) | `wjazzd:` | <https://linkedmusic.ca/graphs/wjazzd/> |


## Prefixes 

### WikiData ### 
| Prefix | Value | Description |
| --- | --- | --- |
| `wd:` | <http://www.wikidata.org/entity/> | Entity/QID |
| `wdt:` | <http://www.wikidata.org/prop/direct/> | Property/PID |
| `wikibase:` | <http://wikiba.se/ontology#> | Wikibase-specific items, useful when performing federated queries with Wikidata |

### Cantus Database ###
| Prefix | Value | Description |
| --- | --- | --- |
| `cdc:` | <https://cantusdatabase.org/chant/> | Chant |
| `cds:` | <https://cantusdatabase.org/source/> | Source |
| `cii:` | <https://cantusindex.org/id/> | Cantus Index ID |

### Cantus Index ###
| Prefix | Value | Description |
| --- | --- | --- |
| `cii:` | <https://cantusindex.org/id/> | Cantus Index ID (chants, genres, and other Cantus Index entities) |

### CKG: APSearch ###
| Prefix | Value | Description |
| --- | --- | --- |
| `apr:` | <https://apsearch.org/record/> | APSearch source record; language, vocals and recording context require source evidence |

### CKG: Detmolder Hoftheater ###
| Prefix | Value | Description |
| --- | --- | --- |
| `dth:` | <https://portal.hoftheater-detmold.de/> | Detmold portal entity (all types share one flat namespace) |

Detmold entities also include GND, VIAF, and GeoNames authority URIs as subjects — see [Authority Files](#authority-files).

### CKG: musiconn.performance ###
| Prefix | Value | Description |
| --- | --- | --- |
| `mce:` | <https://performance.musiconn.de/event/> | Event |
| `mcw:` | <https://performance.musiconn.de/work/> | Work |
| `mcp:` | <https://performance.musiconn.de/person/> | Person |
| `mcl:` | <https://performance.musiconn.de/location/> | Location |
| `mco:` | <https://performance.musiconn.de/corporation/> | Corporation |
| `mcr:` | <https://performance.musiconn.de/series/> | Series |
| `mcj:` | <https://performance.musiconn.de/subject/> | Subject |

musiconn entities also include GND and VIAF authority URIs as subjects — see [Authority Files](#authority-files).

### DIAMM ###
| Prefix | Value | Description |
| --- | --- | --- |
| `da:` | <https://www.diamm.ac.uk/archives/> | Archive |
| `de:` | <https://www.diamm.ac.uk/sets/> | Set |
| `di:` | <https://www.diamm.ac.uk/cities/> | City |
| `dm:` | <https://www.diamm.ac.uk/compositions/> | Composition |
| `dn:` | <https://www.diamm.ac.uk/countries/> | Country |
| `do:` | <https://www.diamm.ac.uk/organizations/> | Organization |
| `dp:` | <https://www.diamm.ac.uk/people/> | People |
| `dr:` | <https://www.diamm.ac.uk/regions/> | Region |
| `ds:` | <https://www.diamm.ac.uk/sources/> | Source |

### Dig That Lick ###
| Prefix | Value | Description |
| --- | --- | --- |
| `dtls:` | <https://dig-that-lick.hfm-weimar.de/similarity_search/details?melid=> | Solo |
| `dtlt:` | <http://www.DTL.org/JE/tracks/> | Track |

### The Global Jukebox ###
| Prefix | Value | Description |
| --- | --- | --- |
| `gjb:` | <https://linkedmusic.ca/graphs/theglobaljukebox/sources/> | Source |
| `gjc:` | <https://theglobaljukebox.org/culture/> | Culture or Society (often mixed within this dataset) |
| `gje:` | <https://linkedmusic.ca/graphs/theglobaljukebox/ensembles/> | Ensemble |
| `gjh:` | <https://linkedmusic.ca/graphs/theglobaljukebox/phonotactics/> | Phonotactics |
| `gji:` | <https://linkedmusic.ca/graphs/theglobaljukebox/instruments/> | Instrument |
| `gjm:` | <https://linkedmusic.ca/graphs/theglobaljukebox/minutage/> | Minutage |
| `gjp:` | <https://linkedmusic.ca/graphs/theglobaljukebox/parlametrics/> | Parlametrics |
| `gjs:` | <https://theglobaljukebox.org/song/> | Song |

### MusicBrainz ###
| Prefix | Value | Description |
| --- | --- | --- |
| `mbae:` | <https://musicbrainz.org/area/> | Area |
| `mbat:` | <https://musicbrainz.org/artist/> | Artist |
| `mbcd:` | <https://musicbrainz.org/cdtoc/> | CD Table of Contents |
| `mbev:` | <https://musicbrainz.org/event/> | Event |
| `mbge:` | <https://musicbrainz.org/genre/> | Genre |
| `mbin:` | <https://musicbrainz.org/instrument/> | Instrument |
| `mbla:` | <https://musicbrainz.org/label/> | Label |
| `mbpl:` | <https://musicbrainz.org/place/> | Place |
| `mbrc:` | <https://musicbrainz.org/recording/> | Recording |
| `mbrg:` | <https://musicbrainz.org/release-group/> | Release Group |
| `mbrl:` | <https://musicbrainz.org/release/> | Release |
| `mbse:` | <https://musicbrainz.org/series/> | Series |
| `mbwo:` | <https://musicbrainz.org/work/> | Work |

### RISM ###
| Prefix | Value | Description |
| --- | --- | --- |
| `ri:` | <https://rism.online/institutions/> | Institution |
| `rp:` | <https://rism.online/people/> | Person |
| `rs:` | <https://rism.online/sources/> | Source |

### The Session ###
| Prefix | Value | Description |
| --- | --- | --- |
| `tst:` | <https://thesession.org/tunes/> | Tune |
| `tsr:` | <https://thesession.org/recordings/> | Recording |
| `tse:` | <https://thesession.org/events/> | Event |
| `tss:` | <https://thesession.org/sessions/> | Session |
| `tsm:` | <https://thesession.org/members/> | Member |

### SIMSSA DB ###
| Prefix | Value | Description |
| --- | --- | --- |
| `sif:` | <https://db.simssa.ca/files/> | File |
| `siw:` | <https://db.simssa.ca/musicalworks/> | Musical Work |
| `sic:` | <https://db.simssa.ca/sections/> | Section |
| `sip:` | <https://db.simssa.ca/persons/> | Person |
| `sis:` | <https://db.simssa.ca/sources/> | Source |
| `sit:` | <https://db.simssa.ca/types/> | Type |

### University of Tennessee Song Index ###
UTSI has no entity-URI prefix: its subjects are query-string identifiers of the form `https://databases.lib.utk.edu/songdb/songdb.php?word=0&title=<TITLE>`, which cannot be abbreviated. Use the graph prefix `utsi:` to scope queries and match on the full URIs.

### Weimar Jazz Database ###
| Prefix | Value | Description |
| --- | --- | --- |
| `wjs:` | <http://mir.audiolabs.uni-erlangen.de/jazztube/solos/solo/> | Solo |
| `wjt:` | <http://mir.audiolabs.uni-erlangen.de/jazztube/tracks/> | Track |
| `wjc:` | <http://mir.audiolabs.uni-erlangen.de/jazztube/compositions/> | Composition |
| `wjr:` | <http://mir.audiolabs.uni-erlangen.de/jazztube/records/> | Record |

### Authority Files ###
These external authority namespaces appear as subjects in the CKG feeds (Detmold, musiconn) via the deterministic authority-ID→Wikidata crosswalk.
| Prefix | Value | Description |
| --- | --- | --- |
| `gnd:` | <https://d-nb.info/gnd/> | GND (Deutsche Nationalbibliothek) |
| `viaf:` | <http://viaf.org/viaf/> | VIAF |
| `geonames:` | <http://sws.geonames.org/> | GeoNames |
