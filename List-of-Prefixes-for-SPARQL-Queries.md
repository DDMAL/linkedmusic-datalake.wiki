The following is a list of prefixes that can be used in SPARQL queries without needing to be explicitly defined. Virtuoso also has a list of standard RDF prefixes that aren't included in this list but that also don't need to be explicitly defined.

One thing to keep in mind is that slashes (`/`) cannot be used with prefixes, so things like `diamm:archives/12` or `diamm/archives:12` are invalid.

For TheSession, URIs for tunebooks are of the form `https://thesession.org/members/{user_id}/sets/{set_id}`, thus making prefixes unusable for this entity type.

For instructions on how to add prefixes, see [this section](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide#1-add-the-name-space-prefix-to-facilitate-the-sparql-query) of the Virtuoso setup guide.

### WikiData ### 
| Prefix | Value |
| --- | --- |
| `wd:` | <http://www.wikidata.org/entity/> |
| `wdt:` | <http://www.wikidata.org/prop/direct/> |

### DIAMM ###
| Prefix | Value |
| --- | --- |
| `da:` | <https://www.diamm.ac.uk/archives/> |
| `de:` | <https://www.diamm.ac.uk/sets/> |
| `di:` | <https://www.diamm.ac.uk/cities/> |
| `dm:` | <https://www.diamm.ac.uk/compositions/> |
| `dn:` | <https://www.diamm.ac.uk/countries/> |
| `do:` | <https://www.diamm.ac.uk/organizations/> |
| `dp:` | <https://www.diamm.ac.uk/people/> |
| `dr:` | <https://www.diamm.ac.uk/regions/> |
| `ds:` | <https://www.diamm.ac.uk/sources/> |

### Dig That Lick ###
| Prefix | Value |
| --- | --- |
| `dtls:` | <https://dig-that-lick.hfm-weimar.de/similarity_search/details?melid=> |
| `dtlt:` | <http://www.dtl.org/JE/tracks/> |

### MusicBrainz ###
| Prefix | Value |
| --- | --- |
| `mbae:` | <https://musicbrainz.org/area/> |
| `mbat:` | <https://musicbrainz.org/artist/> |
| `mbcd:` | <https://musicbrainz.org/cdtoc/> |
| `mbev:` | <https://musicbrainz.org/event/> |
| `mbge:` | <https://musicbrainz.org/genre/> |
| `mbin:` | <https://musicbrainz.org/instrument/> |
| `mbla:` | <https://musicbrainz.org/label/> |
| `mbpl:` | <https://musicbrainz.org/place/> |
| `mbrc:` | <https://musicbrainz.org/recording/> |
| `mbrg:` | <https://musicbrainz.org/release-group/> |
| `mbrl:` | <https://musicbrainz.org/release/> |
| `mbse:` | <https://musicbrainz.org/series/> |
| `mbwo:` | <https://musicbrainz.org/work/> |

### The Global Jukebox ###
| Prefix | Value |
| --- | --- |
| `gjb:` | <https://linkedmusic.ca/graphs/theglobaljukebox/sources/> |
| `gjc:` | <https://theglobaljukebox.org/culture/> |
| `gje:` | <https://linkedmusic.ca/graphs/theglobaljukebox/ensembles/> |
| `gjh:` | <https://linkedmusic.ca/graphs/theglobaljukebox/phonotactics/> |
| `gji:` | <https://linkedmusic.ca/graphs/theglobaljukebox/instruments/> |
| `gjm:` | <https://linkedmusic.ca/graphs/theglobaljukebox/minutage/> |
| `gjp:` | <https://linkedmusic.ca/graphs/theglobaljukebox/parlametrics/> |
| `gjs:` | <https://theglobaljukebox.org/song/> |

### The Session ###
| Prefix | Value |
| --- | --- |
| `tst:` | <https://thesession.org/tunes/> |
| `tsr:` | <https://thesession.org/recordings/> |
| `tse:` | <https://thesession.org/events/> |
| `tss:` | <https://thesession.org/sessions/> |