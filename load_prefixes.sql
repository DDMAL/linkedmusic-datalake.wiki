-- ============================================================================
-- LinkedMusic — load Virtuoso persistent namespace prefixes
-- Run in iSQL as the `dba` user (these are DB.DBA.* procedures).
--   Mode 2 = PERSISTENT: survives restart AND makes the prefix usable in SPARQL
--   without an explicit PREFIX declaration. Finish with `checkpoint;` or the
--   decls can be lost on the next restart (OpenLink issue #737).
-- All graph IRIs + entity namespaces verified against the live store on
-- 2026-07-07 (SELECT DISTINCT ?g, plus per-graph subject-namespace scans).
-- ============================================================================

-- ---- Wikidata --------------------------------------------------------------
DB.DBA.XML_SET_NS_DECL('wd',       'http://www.wikidata.org/entity/',      2);
DB.DBA.XML_SET_NS_DECL('wdt',      'http://www.wikidata.org/prop/direct/', 2);
DB.DBA.XML_SET_NS_DECL('wikibase', 'http://wikiba.se/ontology#',           2);

-- ---- Named-graph prefixes (use as `GRAPH cdb: { ... }`) --------------------
DB.DBA.XML_SET_NS_DECL('cdb',         'https://linkedmusic.ca/graphs/cantusdb/',         2);
DB.DBA.XML_SET_NS_DECL('cantusindex', 'https://linkedmusic.ca/graphs/cantusindex/',      2);
DB.DBA.XML_SET_NS_DECL('apsearch',    'https://linkedmusic.ca/graphs/ckg-apsearch/',     2);
DB.DBA.XML_SET_NS_DECL('detmold',     'https://linkedmusic.ca/graphs/ckg-detmold/',      2);
DB.DBA.XML_SET_NS_DECL('musiconn',    'https://linkedmusic.ca/graphs/ckg-musiconn/',     2);
DB.DBA.XML_SET_NS_DECL('diamm',       'https://linkedmusic.ca/graphs/diamm/',            2);
DB.DBA.XML_SET_NS_DECL('dtl',         'https://linkedmusic.ca/graphs/dig-that-lick/',    2);
DB.DBA.XML_SET_NS_DECL('gj',          'https://linkedmusic.ca/graphs/theglobaljukebox/', 2);
DB.DBA.XML_SET_NS_DECL('mb',          'https://linkedmusic.ca/graphs/musicbrainz/',      2);
DB.DBA.XML_SET_NS_DECL('rism',        'https://linkedmusic.ca/graphs/rism/',             2);
DB.DBA.XML_SET_NS_DECL('simssa',      'https://linkedmusic.ca/graphs/simssadb/',         2);
DB.DBA.XML_SET_NS_DECL('ts',          'https://linkedmusic.ca/graphs/thesession/',       2);
DB.DBA.XML_SET_NS_DECL('utsi',        'https://linkedmusic.ca/graphs/utsi/',             2);
DB.DBA.XML_SET_NS_DECL('wjazzd',      'https://linkedmusic.ca/graphs/wjazzd/',           2);

-- ============================================================================
-- Entity-URI prefixes.  The originals were never (re)loaded either; these are
-- verified against live data, with two corrections vs. the wiki (noted inline).
-- ============================================================================

-- ---- Cantus Database -------------------------------------------------------
DB.DBA.XML_SET_NS_DECL('cdc', 'https://cantusdatabase.org/chant/',  2);
DB.DBA.XML_SET_NS_DECL('cds', 'https://cantusdatabase.org/source/', 2);
DB.DBA.XML_SET_NS_DECL('cii', 'https://cantusindex.org/id/',        2);  -- also the Cantus Index graph's entity IDs

-- ---- DIAMM -----------------------------------------------------------------
DB.DBA.XML_SET_NS_DECL('da', 'https://www.diamm.ac.uk/archives/',      2);
DB.DBA.XML_SET_NS_DECL('de', 'https://www.diamm.ac.uk/sets/',          2);
DB.DBA.XML_SET_NS_DECL('di', 'https://www.diamm.ac.uk/cities/',        2);
DB.DBA.XML_SET_NS_DECL('dm', 'https://www.diamm.ac.uk/compositions/',  2);
DB.DBA.XML_SET_NS_DECL('dn', 'https://www.diamm.ac.uk/countries/',     2);
DB.DBA.XML_SET_NS_DECL('do', 'https://www.diamm.ac.uk/organizations/', 2);
DB.DBA.XML_SET_NS_DECL('dp', 'https://www.diamm.ac.uk/people/',        2);
DB.DBA.XML_SET_NS_DECL('dr', 'https://www.diamm.ac.uk/regions/',       2);
DB.DBA.XML_SET_NS_DECL('ds', 'https://www.diamm.ac.uk/sources/',       2);

-- ---- Dig That Lick   (CORRECTION: tracks host is www.DTL.org, uppercase) ----
DB.DBA.XML_SET_NS_DECL('dtlt', 'http://www.DTL.org/JE/tracks/', 2);       -- wiki wrongly says www.dtl.org
DB.DBA.XML_SET_NS_DECL('dtls', 'https://dig-that-lick.hfm-weimar.de/similarity_search/details?melid=', 2);

-- ---- The Global Jukebox ----------------------------------------------------
DB.DBA.XML_SET_NS_DECL('gjb', 'https://linkedmusic.ca/graphs/theglobaljukebox/sources/',      2);
DB.DBA.XML_SET_NS_DECL('gjc', 'https://theglobaljukebox.org/culture/',                        2);
DB.DBA.XML_SET_NS_DECL('gje', 'https://linkedmusic.ca/graphs/theglobaljukebox/ensembles/',    2);
DB.DBA.XML_SET_NS_DECL('gjh', 'https://linkedmusic.ca/graphs/theglobaljukebox/phonotactics/', 2);
DB.DBA.XML_SET_NS_DECL('gji', 'https://linkedmusic.ca/graphs/theglobaljukebox/instruments/',  2);
DB.DBA.XML_SET_NS_DECL('gjm', 'https://linkedmusic.ca/graphs/theglobaljukebox/minutage/',     2);
DB.DBA.XML_SET_NS_DECL('gjp', 'https://linkedmusic.ca/graphs/theglobaljukebox/parlametrics/', 2);
DB.DBA.XML_SET_NS_DECL('gjs', 'https://theglobaljukebox.org/song/',                           2);

-- ---- MusicBrainz   (source URIs: https://musicbrainz.org/<type>/<mbid>) -----
DB.DBA.XML_SET_NS_DECL('mbae', 'https://musicbrainz.org/area/',          2);
DB.DBA.XML_SET_NS_DECL('mbat', 'https://musicbrainz.org/artist/',        2);
DB.DBA.XML_SET_NS_DECL('mbcd', 'https://musicbrainz.org/cdtoc/',         2);
DB.DBA.XML_SET_NS_DECL('mbev', 'https://musicbrainz.org/event/',         2);
DB.DBA.XML_SET_NS_DECL('mbge', 'https://musicbrainz.org/genre/',         2);
DB.DBA.XML_SET_NS_DECL('mbin', 'https://musicbrainz.org/instrument/',    2);
DB.DBA.XML_SET_NS_DECL('mbla', 'https://musicbrainz.org/label/',         2);
DB.DBA.XML_SET_NS_DECL('mbpl', 'https://musicbrainz.org/place/',         2);
DB.DBA.XML_SET_NS_DECL('mbrc', 'https://musicbrainz.org/recording/',     2);
DB.DBA.XML_SET_NS_DECL('mbrg', 'https://musicbrainz.org/release-group/', 2);
DB.DBA.XML_SET_NS_DECL('mbrl', 'https://musicbrainz.org/release/',       2);
DB.DBA.XML_SET_NS_DECL('mbse', 'https://musicbrainz.org/series/',        2);
DB.DBA.XML_SET_NS_DECL('mbwo', 'https://musicbrainz.org/work/',          2);

-- ---- RISM   (top-level entities; nested `.../holdings/<id>` isn't prefixable)
DB.DBA.XML_SET_NS_DECL('ri', 'https://rism.online/institutions/', 2);
DB.DBA.XML_SET_NS_DECL('rp', 'https://rism.online/people/',       2);
DB.DBA.XML_SET_NS_DECL('rs', 'https://rism.online/sources/',      2);

-- ---- The Session   (tunebook `members/<id>/sets/<id>` URIs aren't prefixable)
DB.DBA.XML_SET_NS_DECL('tst', 'https://thesession.org/tunes/',      2);
DB.DBA.XML_SET_NS_DECL('tsr', 'https://thesession.org/recordings/', 2);
DB.DBA.XML_SET_NS_DECL('tse', 'https://thesession.org/events/',     2);
DB.DBA.XML_SET_NS_DECL('tss', 'https://thesession.org/sessions/',   2);
DB.DBA.XML_SET_NS_DECL('tsm', 'https://thesession.org/members/',    2);  -- data-derived; wiki omits it

-- ---- Shared authority prefixes (appear as subjects in the CKG feeds) --------
DB.DBA.XML_SET_NS_DECL('gnd',      'https://d-nb.info/gnd/',   2);
DB.DBA.XML_SET_NS_DECL('viaf',     'http://viaf.org/viaf/',    2);
DB.DBA.XML_SET_NS_DECL('geonames', 'http://sws.geonames.org/', 2);

-- ============================================================================
-- NEW per-graph entity prefixes for the graphs the wiki never covered.
-- Abbreviations are PROPOSALS following the existing convention — adjust freely.
-- (UTSI has none: its subjects are songdb.php?...&title= query-string URIs,
--  not prefixable. Cantus Index reuses `cii` above.)
-- ============================================================================

-- CKG: APSearch
DB.DBA.XML_SET_NS_DECL('apr', 'https://apsearch.org/record/', 2);

-- CKG: Detmolder Hoftheater (portal IDs are flat under the host root)
DB.DBA.XML_SET_NS_DECL('dth', 'https://portal.hoftheater-detmold.de/', 2);

-- CKG: musiconn.performance
DB.DBA.XML_SET_NS_DECL('mce', 'https://performance.musiconn.de/event/',       2);
DB.DBA.XML_SET_NS_DECL('mcw', 'https://performance.musiconn.de/work/',        2);
DB.DBA.XML_SET_NS_DECL('mcp', 'https://performance.musiconn.de/person/',      2);
DB.DBA.XML_SET_NS_DECL('mcl', 'https://performance.musiconn.de/location/',    2);
DB.DBA.XML_SET_NS_DECL('mco', 'https://performance.musiconn.de/corporation/', 2);
DB.DBA.XML_SET_NS_DECL('mcr', 'https://performance.musiconn.de/series/',      2);
DB.DBA.XML_SET_NS_DECL('mcj', 'https://performance.musiconn.de/subject/',     2);

-- SIMSSA DB
DB.DBA.XML_SET_NS_DECL('sif', 'https://db.simssa.ca/files/',        2);
DB.DBA.XML_SET_NS_DECL('siw', 'https://db.simssa.ca/musicalworks/', 2);
DB.DBA.XML_SET_NS_DECL('sic', 'https://db.simssa.ca/sections/',     2);
DB.DBA.XML_SET_NS_DECL('sip', 'https://db.simssa.ca/persons/',      2);
DB.DBA.XML_SET_NS_DECL('sis', 'https://db.simssa.ca/sources/',      2);
DB.DBA.XML_SET_NS_DECL('sit', 'https://db.simssa.ca/types/',        2);

-- Weimar Jazz Database
DB.DBA.XML_SET_NS_DECL('wjs', 'http://mir.audiolabs.uni-erlangen.de/jazztube/solos/solo/',   2);
DB.DBA.XML_SET_NS_DECL('wjt', 'http://mir.audiolabs.uni-erlangen.de/jazztube/tracks/',       2);
DB.DBA.XML_SET_NS_DECL('wjc', 'http://mir.audiolabs.uni-erlangen.de/jazztube/compositions/', 2);
DB.DBA.XML_SET_NS_DECL('wjr', 'http://mir.audiolabs.uni-erlangen.de/jazztube/records/',      2);

-- ---- Persist ---------------------------------------------------------------
checkpoint;

-- ---- Verify (run these after) ----------------------------------------------
-- List everything now defined:
--   SELECT * FROM DB.DBA.SYS_XML_PERSISTENT_NS_DECL ORDER BY 1;
-- Confirm a prefix resolves in SPARQL (note the leading SPARQL keyword in iSQL):
--   SPARQL SELECT (COUNT(*) AS ?c) WHERE { GRAPH cdb: { ?s ?p ?o } };
--   SPARQL SELECT ?o WHERE { wd:Q42 rdfs:label ?o } LIMIT 1;
