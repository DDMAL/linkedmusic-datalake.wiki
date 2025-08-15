
The following is a list of prefixes that can be used in SPARQL queries without needing to be explicitly defined. Virtuoso also has a list of standard RDF prefixes that aren't included in this list but that also don't need to be explicitly defined.

One thing to keep in mind is that slashes (`/`) cannot be used with prefixes, so things like `diamm:archives/12` or `diamm/archives:12` are invalid.

For TheSession, URIs for tunebooks are of the form `https://thesession.org/members/{user_id}/sets/{set_id}`, thus making prefixes unusable for this entity type.

For instructions on how to add prefixes, see [this section](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide#1-add-the-name-space-prefix-to-facilitate-the-sparql-query) of the Virtuoso setup guide.

## Graph Names

The following prefixes may be used when selecting graphs to query within. Clicking the name of the graph in the table below will bring you to a list of graph-specific prefixes that may be helpful when crafting queries.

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
| [DIAMM](#diamm) | `diamm:` | <https://linkedmusic.ca/graphs/diamm/> |
| [Dig That Lick](#dig-that-lick) | `dtl:` | <https://linkedmusic.ca/graphs/dig-that-lick/> |
| [The Global Jukebox](#the-global-jukebox) | `gj:` | <https://linkedmusic.ca/graphs/theglobaljukebox/> |
| [MusicBrainz](#musicbrainz) | `mb:` | <https://linkedmusic.ca/graphs/musicbrainz/> |
| [RISM](#rism) | `rism:` | <https://linkedmusic.ca/graphs/rism/> |
| [The Session](#the-session) | `ts:` | <https://linkedmusic.ca/graphs/thesession/> |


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
| `dtlt:` | <http://www.dtl.org/JE/tracks/> | Track |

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