# Table of Contents
- [DIAMM](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#diamm)
- [The Session](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#the-session)
- [MusicBrainz](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#musicbrainz)
- [The Global Jukebox](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#the-global-jukebox)
- [Dig That Lick](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#dig-that-lick)
- [Cantus DB](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#cantus-db)
- [RISM](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#rism)
- [UTSI](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#utsi--university-of-tennessee-song-index)
- [Cantus Index](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#cantus-index)
- [Weimar Jazz Database](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#weimar-jazz-database)
- [SIMSSA DB](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#simssa-db)
- [CKG: APSearch (Arab Phonogram Search)](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-apsearch-arab-phonogram-search)
- [CKG: Detmolder Hoftheater](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-detmolder-hoftheater)
- [CKG: musiconn.performance](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#ckg-musiconnperformance)

# DIAMM 
(Updated 15 August 2025)

## Graph Visual
![diamm](https://github.com/user-attachments/assets/3f80a6e7-8795-4442-8214-0d95706ec46e)

## RDF Ontology
```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix diamm:	<https://linkedmusic.ca/graphs/diamm/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .

diamm:Composition
	rdfs:label	"label" ;
	wdt:P136	"genre" ;
	wdt:P361	diamm:Source ;
	wdt:P86	diamm:Person , "composer" .
diamm:Archive
	rdfs:label	"label" ;
	wdt:P11550	"RISM siglum" ;
	wdt:P131	diamm:City ;
	wdt:P2888	"exact match" ;
	wdt:P5504	"RISM ID" .
diamm:City
	rdfs:label	"label" ;
	wdt:P131	diamm:Region ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" .
diamm:Country
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
diamm:Organization
	rdfs:label	"label" ;
	wdt:P131	diamm:City ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" ;
	wdt:P1343	diamm:Source ;
	wdt:P31	"instance of" .
diamm:Person
	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P5504	"RISM ID" ;
	wdt:P1343	diamm:Source ;
	wdt:P214	"VIAF cluster ID" ;
	wdt:P569	"date of birth" ;
	wdt:P570	"date of death" ;
	skos:altLabel	"alt label" .
diamm:Region
	rdfs:label	"label" ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" .
diamm:Set
	wdt:P217	"inventory number" ;
	wdt:P31	"instance of" .
diamm:Source
	rdfs:label	"label" ;
	wdt:P88	diamm:Organization , diamm:Person ;
	wdt:P131	diamm:City ;
	wdt:P361	diamm:Set ;
	wdt:P547	diamm:Person ;
	wdt:P941	diamm:Organization , diamm:Person ;
	wdt:P276	diamm:Archive , diamm:Organization ;
	wdt:P31	"instance of" ;
	wdt:P767	diamm:Person ;
	wdt:P123	diamm:Organization , diamm:Person ;
	wdt:P127	diamm:Organization , diamm:Person ;
	wdt:P825	diamm:Organization , diamm:Person ;
	wdt:P61	diamm:Person ;
	wdt:P11603	diamm:Person ;
	wdt:P1535	diamm:Organization , diamm:Person ;
	wdt:P2679	diamm:Person ;
	wdt:P859	diamm:Organization , diamm:Person ;
	wdt:P655	diamm:Person ;
	wdt:P1071	diamm:Organization ;
	wdt:P98	diamm:Person ;
	wdt:P50	diamm:Organization , diamm:Person ;
	wdt:P872	diamm:Person .
```

# The Session 
(Updated 15 August 2025)

## Graph Visual
![thesession](https://github.com/user-attachments/assets/3d87fb68-4fe6-456f-afe1-b3f2159a3553)

## RDF Ontology
```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix ts:	<https://linkedmusic.ca/graphs/thesession/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .

ts:Member
	rdfs:label	"label" .
ts:Session
	wdt:P131	"located in the administrative territorial entity" ;
	wdt:P17	"country" ;
	wdt:P276	"location" ;
	wdt:P625	"coordinate location" .
ts:Events
	rdfs:label	"label" ;
	wdt:P131	"located in the administrative territorial entity" ;
	wdt:P17	"country" ;
	wdt:P276	"location" ;
	wdt:P580	"start time" ;
	wdt:P582	"end time" ;
	wdt:P625	"coordinate location" .
ts:Tuneset
	wdt:P527	ts:Tune ;
	wdt:P170	ts:Member ;
	wdt:P571	"inception" .
ts:Tune
	rdfs:label	"label" ;
	skos:altLabel	"alt label" ;
	wdt:P747	ts:TuneSetting .
ts:TuneSetting
	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P3440	"time signature" .
ts:Recording
	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P175	"performer" ;
	wdt:P658	ts:Tune .
```

# MusicBrainz 
(Updated 15 August 2025)

## Graph Visual
![musicbrainz](https://github.com/user-attachments/assets/e975aa4e-73ca-4cf7-86c3-63e223f28de3)

## RDF Ontology

```SPARQL
@prefix rdfs:    <http://www.w3.org/2000/01/rdf-schema#> .
@prefix mb:    <https://linkedmusic.ca/graphs/musicbrainz/> .
@prefix wdt:    <http://www.wikidata.org/prop/direct/> .
@prefix skos:    <http://www.w3.org/2004/02/skos/core#> .

mb:Area
        rdfs:label        "label" ;
        wdt:P136        mb:Genre ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P571        "inception" ;
        wdt:P576        "dissolved, abolished or demolished date" ;
        wdt:P131        mb:Area ;
        wdt:P85        mb:Work ;
        skos:altLabel        "alt label" .
mb:Artist
        rdfs:label        "label" ;
        wdt:P1066        mb:Artist ;
        wdt:P108        mb:Artist , mb:Label , mb:Place ;
        wdt:P123        mb:Label ;
        wdt:P127        mb:Place ;
        wdt:P1344        mb:Event ;
        wdt:P136        mb:Genre ;
        wdt:P138        mb:Artist , mb:Label , mb:Place , mb:ReleaseGroup , mb:Work ;
        wdt:P1416        mb:Place ;
        wdt:P21        "sex or gender" ;
        wdt:P26        mb:Artist ;
        wdt:P264        mb:Label ;
        wdt:P2652        mb:Artist ;
        wdt:P27        mb:Area ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P3174        mb:Artist ;
        wdt:P3300        mb:Artist ;
        wdt:P3373        mb:Artist ;
        wdt:P361        mb:Artist , mb:Series ;
        wdt:P40        mb:Artist ;
        wdt:P451        mb:Artist ;
        wdt:P521        mb:Artist ;
        wdt:P527        mb:Artist ;
        wdt:P569        "date of birth" ;
        wdt:P570        "date of death" ;
        wdt:P571        "inception" ;
        wdt:P576        "dissolved, abolished or demolished date" ;
        wdt:P69        mb:Place ;
        wdt:P725        mb:Artist ;
        wdt:P742        mb:Artist ;
        wdt:P825        mb:Artist ;
        wdt:P8810        mb:Artist ;
        wdt:P972        mb:Series ;
        wdt:P57        mb:Place ;
        wdt:P19        mb:Area ;
        wdt:P20        mb:Area ;
        wdt:P740        mb:Area ;
        skos:altLabel        "alt label" .
mb:Event
        rdfs:label        "label" ;
        wdt:P136        mb:Genre ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P3300        mb:Artist ;
        wdt:P527        mb:Event ;
        wdt:P1365        mb:Event ;
        wdt:P1366        mb:Event ;
        wdt:P110        mb:Artist ;
        wdt:P12484        mb:Artist ;
        wdt:P144        mb:Recording , mb:Release , mb:ReleaseGroup ;
        wdt:P170        mb:Artist ;
        wdt:P175        mb:Artist ;
        wdt:P179        mb:Series ;
        wdt:P2550        mb:ReleaseGroup ;
        wdt:P276        mb:Area , mb:Place ;
        wdt:P287        mb:Artist ;
        wdt:P371        mb:Artist ;
        wdt:P5028        mb:Artist ;
        wdt:P580        "start time" ;
        wdt:P582        "end time" ;
        wdt:P585        "point in time" ;
        wdt:P664        mb:Label ;
        wdt:P710        mb:Artist ;
        wdt:P915        mb:Recording ;
        skos:altLabel        "alt label" .
mb:Genre
        rdfs:label        "label" ;
        wdt:P138        mb:Artist , mb:Area , mb:Label , mb:Place , mb:ReleaseGroup ;
        wdt:P2888        "exact match" ;
        wdt:P495        mb:Area .
mb:Instrument
        rdfs:label        "label" ;
        wdt:P136        mb:Genre ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P527        mb:Instrument ;
        wdt:P1531        mb:Instrument ;
        wdt:P155        mb:Instrument ;
        wdt:P156        mb:Instrument ;
        wdt:P279        mb:Instrument ;
        wdt:P61        mb:Artist , mb:Label ;
        wdt:P7084        mb:Instrument ;
        wdt:P495        mb:Area ;
        skos:altLabel        "alt label" .
mb:Label
        rdfs:label        "label" ;
        wdt:P127        mb:Artist ;
        wdt:P136        mb:Genre ;
        wdt:P138        mb:Work ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P571        "inception" ;
        wdt:P576        "dissolved, abolished or demolished date" ;
        wdt:P112        mb:Artist ;
        wdt:P159        mb:Area ;
        wdt:P17        mb:Area ;
        wdt:P750        mb:Label ;
        wdt:P9237        mb:Label ;
        wdt:P1365        mb:Label ;
        wdt:P1366        mb:Label ;
        wdt:P355        mb:Label ;
        wdt:P749        mb:Label ;
        skos:altLabel        "alt label" .
mb:Place
        rdfs:label        "label" ;
        wdt:P127        mb:Artist , mb:Label ;
        wdt:P136        mb:Genre ;
        wdt:P138        mb:Artist ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P361        mb:Place ;
        wdt:P527        mb:Place ;
        wdt:P571        "inception" ;
        wdt:P576        "dissolved, abolished or demolished date" ;
        wdt:P825        mb:Work ;
        wdt:P131        mb:Area ;
        wdt:P112        mb:Artist ;
        wdt:P1365        mb:Place ;
        wdt:P1366        mb:Place ;
        wdt:P915        mb:Recording ;
        wdt:P1037        mb:Artist ;
        wdt:P625        "coordinate location" ;
        wdt:P6375        "street address" ;
        skos:altLabel        "alt label" .
mb:Recording
        rdfs:label        "label" ;
        wdt:P123        mb:Label ;
        wdt:P136        mb:Genre ;
        wdt:P2888        "exact match" ;
        wdt:P3174        mb:Artist ;
        wdt:P3300        mb:Artist ;
        wdt:P361        mb:Recording ;
        wdt:P527        mb:Recording ;
        wdt:P57        mb:Artist ;
        wdt:P1071        mb:Area , mb:Place ;
        wdt:P10806        mb:Artist ;
        wdt:P12617        mb:Artist ;
        wdt:P161        mb:Artist ;
        wdt:P162        mb:Artist , mb:Label ;
        wdt:P1809        mb:Artist ;
        wdt:P2047        "duration" ;
        wdt:P272        mb:Label ;
        wdt:P3301        mb:Label ;
        wdt:P344        mb:Artist ;
        wdt:P3931        mb:Artist , mb:Label ;
        wdt:P4969        mb:Recording ;
        wdt:P5024        mb:Artist ;
        wdt:P5202        mb:Artist , mb:Label ;
        wdt:P5707        mb:Artist , mb:Recording , mb:Release ;
        wdt:P6275        mb:Artist ;
        wdt:P6718        mb:Recording ;
        wdt:P6942        mb:Artist ;
        wdt:P736        mb:Artist ;
        wdt:P767        mb:Artist ;
        wdt:P8546        mb:Area , mb:Place ;
        wdt:P943        mb:Artist ;
        wdt:P9767        mb:Recording ;
        wdt:P98        mb:Artist , mb:Label ;
        wdt:P9810        mb:Recording ;
        wdt:P110        mb:Artist ;
        wdt:P144        mb:Recording ;
        wdt:P175        mb:Artist ;
        wdt:P179        mb:Series ;
        wdt:P2550        mb:Work ;
        wdt:P287        mb:Artist ;
        wdt:P5028        mb:Artist ;
        wdt:P915        mb:Area , mb:Event , mb:Place ;
        wdt:P577        "publication date" ;
        skos:altLabel        "alt label" ;
        wdt:P870        mb:Instrument .
mb:Release
        rdfs:label        "label" ;
        wdt:P123        mb:Artist , mb:Label ;
        wdt:P136        mb:Genre ;
        wdt:P264        mb:Label ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P3174        mb:Artist , mb:Label ;
        wdt:P3300        mb:Artist ;
        wdt:P361        mb:ReleaseGroup ;
        wdt:P57        mb:Artist ;
        wdt:P1534        "end cause" ;
        wdt:P655        mb:Artist ;
        wdt:P155        mb:Release ;
        wdt:P156        mb:Release ;
        wdt:P750        mb:Label ;
        wdt:P1071        mb:Area , mb:Place ;
        wdt:P10806        mb:Artist ;
        wdt:P162        mb:Artist ;
        wdt:P272        mb:Label ;
        wdt:P344        mb:Artist , mb:Label ;
        wdt:P3931        mb:Artist , mb:Label ;
        wdt:P5024        mb:Artist ;
        wdt:P5202        mb:Artist , mb:Label ;
        wdt:P5707        mb:Artist ;
        wdt:P6275        mb:Artist , mb:Label ;
        wdt:P767        mb:Artist ;
        wdt:P8546        mb:Area , mb:Place ;
        wdt:P943        mb:Artist ;
        wdt:P9767        mb:Release ;
        wdt:P98        mb:Artist , mb:Label ;
        wdt:P1365        mb:Release ;
        wdt:P1366        mb:Release ;
        wdt:P87        mb:Artist ;
        wdt:P110        mb:Artist , mb:Label ;
        wdt:P144        mb:Event ;
        wdt:P175        mb:Artist ;
        wdt:P287        mb:Artist , mb:Label ;
        wdt:P5028        mb:Artist ;
        wdt:P176        mb:Label ;
        wdt:P50        mb:Artist ;
        wdt:P577        "publication date" ;
        wdt:P629        mb:Release ;
        wdt:P658        mb:Recording ;
        wdt:P676        mb:Artist ;
        wdt:P86        mb:Artist ;
        wdt:P872        mb:Label ;
        wdt:P9813        "container" ;
        wdt:P495        mb:Area ;
        skos:altLabel        "alt label" ;
        wdt:P1081        mb:Area .
mb:ReleaseGroup
        rdfs:label        "label" ;
        wdt:P136        mb:Genre ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P361        mb:ReleaseGroup ;
        wdt:P527        mb:ReleaseGroup ;
        wdt:P825        mb:Artist , mb:Label ;
        wdt:P12617        mb:Artist ;
        wdt:P9810        mb:ReleaseGroup ;
        wdt:P144        mb:Series , mb:ReleaseGroup ;
        wdt:P175        mb:Artist ;
        wdt:P179        mb:Series ;
        wdt:P2550        mb:ReleaseGroup ;
        wdt:P577        "publication date" ;
        wdt:P629        mb:ReleaseGroup ;
        wdt:P658        mb:ReleaseGroup ;
        skos:altLabel        "alt label" .
mb:Series
        rdfs:label        "label" ;
        wdt:P123        mb:Label ;
        wdt:P136        mb:Genre ;
        wdt:P138        mb:Artist , mb:ReleaseGroup ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P361        mb:Series ;
        wdt:P527        mb:Series ;
        wdt:P112        mb:Artist ;
        wdt:P175        mb:Artist ;
        wdt:P179        mb:Release , mb:ReleaseGroup ;
        wdt:P276        mb:Area , mb:Place ;
        wdt:P50        mb:Artist ;
        skos:altLabel        "alt label" .
mb:Work
        rdfs:label        "label" ;
        wdt:P123        mb:Artist , mb:Label ;
        wdt:P136        mb:Genre ;
        wdt:P138        mb:Artist , mb:Work ;
        wdt:P2888        "exact match" ;
        wdt:P31        "instance of" ;
        wdt:P361        mb:Work ;
        wdt:P527        mb:Work ;
        wdt:P825        mb:Artist , mb:Area , mb:Label , mb:Place ;
        wdt:P655        mb:Artist ;
        wdt:P1071        mb:Area , mb:Place ;
        wdt:P10806        mb:Artist ;
        wdt:P4969        mb:Work ;
        wdt:P5202        mb:Artist ;
        wdt:P87        mb:Artist ;
        wdt:P144        mb:Work ;
        wdt:P179        mb:Series ;
        wdt:P50        mb:Artist ;
        wdt:P629        mb:Work ;
        wdt:P676        mb:Artist ;
        wdt:P86        mb:Artist ;
        wdt:P11849        mb:Artist ;
        skos:altLabel        "alt label" ;
        wdt:P1701        mb:Area ;
        wdt:P2567        mb:Artist ;
        wdt:P407        "language of work or name" ;
        wdt:P4647        mb:Area , mb:Event , mb:Place ;
        wdt:P5059        mb:Work ;
        wdt:P6166        mb:Work ;
        wdt:P826        "tonality" ;
        wdt:P8535        "tala" ;
        wdt:P8536        "raga" ;
        wdt:P88        mb:Artist , mb:Area , mb:Label , mb:Place , mb:Series .

```

# The Global Jukebox 
(Updated 15 August 2025)

## Graph Visual
![globaljukebox](https://github.com/user-attachments/assets/7325b198-2ff1-47e5-b3b0-7af3405102dc)

## RDF Ontology

```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix gj:	<https://linkedmusic.ca/graphs/theglobaljukebox/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .

gj:Culture
	rdfs:label	"label" ;
	wdt:P17	"country" ;
	wdt:P2888	"exact match" ;
	wdt:P361	"part of" ;
	wdt:P2341	"indigenous to" ;
	wdt:P2936	"language used" ;
	wdt:P4970	"alternative name" ;
	skos:altLabel	"alt label" .
gj:Ensemble
	wdt:P136	"genre" ;
	wdt:P870	"instrumentation" ;
	wdt:P2596	gj:Culture .
gj:Instrument
	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P2341	gj:Culture , "indigenous to" ;
	wdt:P248	"stated in" .
gj:Minutage
	rdfs:label	"label" ;
	wdt:P2596	gj:Culture ;
	wdt:P921	gj:Song .
gj:Parlametrics
	rdfs:label	"label" ;
	wdt:P407	"language of work or name" ;
	wdt:P31	"instance of" ;
	wdt:P585	"point in time" ;
	wdt:P8546	"recording location" ;
	wdt:P1840	"investigated by" .
gj:Phonotactics
	wdt:P921	gj:Song .
gj:Song
	rdfs:label	"label" ;
	wdt:P136	"genre" ;
	wdt:P585	"point in time" ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" ;
	wdt:P2341	"indigenous to" ;
	wdt:P2596	gj:Culture ;
	wdt:P495	"country of origin" ;
	wdt:P10893	"recordist" .
gj:Source
	rdfs:label	"label" ;
	wdt:P921	gj:Culture ;
	wdt:P577	"publication date" ;
	wdt:P50	"author" .
```

# Dig That Lick 
(Updated 15 August 2025)

## Graph Visual
![dtl](https://github.com/user-attachments/assets/8aa1551e-d198-43eb-951e-d14417bc7035)

## RDF Ontology

```SPARQL
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix dtl:	<https://linkedmusic.ca/graphs/dig-that-lick/> .
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .

dtl:Solo
	wdt:P361	dtl:Track ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" .
dtl:Track
	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P361	"part of" ;
	wdt:P10135	"recording date" ;
	wdt:P175	"performer" ;
	wdt:P8546	"recording location" .
```

# Cantus DB
(Updated 15 August 2025)

## Graph Visual
![cantusdb](https://github.com/user-attachments/assets/d93d9435-a399-4b83-9a1e-0ce57c52cf70)

## RDF Ontology

```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix cdb:	<https://linkedmusic.ca/graphs/cantusdb/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .

cdb:Source
	rdfs:label	"label" ;
	wdt:P276	"location" .
cdb:Chant
	rdfs:label	"label" ;
	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P361	cdb:Source ;
	wdt:P366	"has use" ;
	wdt:P837	"day in year for periodic occurrence" .
```

# UTSI ( University of Tennessee Song Index)
(Updated 15 March 2026)

## Graph Visual
<img width="1002" height="945" alt="utsi_rdf_graph" src="https://github.com/user-attachments/assets/b72d8116-dfce-4651-8077-693a12585be8" />


## RDF Ontology

```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix utsi:	<https://linkedmusic.ca/graphs/utsi/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
utsi:Song	rdfs:label	"label" .
utsi:Song	wdt:P407	"language of work or name" ;
	wdt:P136	"genre" ;
	wdt:P361	utsi:Anthology ;
	wdt:P86	"composer" ;
	wdt:P1922	"first line"
    utsi:chorusFirstLine	"chorus first line"  ;
	wdt:P870	"instrumentation" ;
	wdt:P1071	"location of creation" ;
	wdt:P676	"lyricist" ;
	wdt:P1433	"published in" .
utsi:Anthology	rdfs:label	"label" ;
	wdt:P217	"inventory number" ;
	wdt:P31	"instance of" .
```

# RISM
(Updated 12 April 2026)

## Graph Visual
<img width="911" height="2815" alt="rdf-grapher" src="https://github.com/user-attachments/assets/ee233402-f12e-4b23-9846-8742c76a1ec8" />


## RDF Ontology

```SPARQL
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix rism:	<https://linkedmusic.ca/graphs/rism/> .
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .

rism:Exemplar
	wdt:P86	rism:Person ;
	wdt:P276	rism:Institution ;
	wdt:P127	rism:Institution , rism:Person ;
	wdt:P825	rism:Institution , rism:Person ;
	wdt:P110	rism:Person ;
	wdt:P655	rism:Person ;
	wdt:P175	rism:Institution , rism:Person ;
	wdt:P5202	rism:Person ;
	wdt:P98	rism:Person ;
	wdt:P872	rism:Institution , rism:Person ;
	wdt:P6819	rism:Person .
rism:Incipit
	rdfs:label	"label" ;
	wdt:P2701	"file format" ;
	wdt:P3440	"time signature" .
rism:Source
	rdfs:label	"label" ;
	wdt:P5059	rism:Source ;
	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P361	rism:Source ;
	wdt:P86	rism:Institution , rism:Person ;
	wdt:P527	rism:Source ;
	wdt:P1922	rism:Incipit ;
	wdt:P276	rism:Institution ;
	wdt:P569	"date of birth" ;
	wdt:P570	"date of death" ;
	wdt:P767	rism:Person ;
	wdt:P123	rism:Institution , rism:Person ;
	wdt:P127	rism:Institution , rism:Person ;
	wdt:P825	rism:Institution , rism:Person ;
	wdt:P859	rism:Person ;
	wdt:P110	rism:Person ;
	wdt:P655	rism:Person ;
	wdt:P175	rism:Institution , rism:Person ;
	wdt:P1809	rism:Person ;
	wdt:P3931	rism:Institution , rism:Person ;
	wdt:P5202	rism:Person ;
	wdt:P98	rism:Institution , rism:Person ;
	wdt:P87	rism:Person ;
	wdt:P50	rism:Person ;
	wdt:P676	rism:Person ;
	wdt:P872	rism:Institution , rism:Person ;
	wdt:P750	rism:Institution , rism:Person ;
	wdt:P6819	rism:Institution , rism:Person ;
	wdt:P12328	rism:Source .
rism:Place
	rdfs:label	"label" .
rism:Subject
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
rism:Institution
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
rism:Person
	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P1038	rism:Person ;
	wdt:P26	rism:Person ;
	wdt:P3373	rism:Person ;
	wdt:P40	rism:Person ;
	wdt:P1889	rism:Person .
```

# Cantus Index
(Updated 26 March 2026)

Graph Visual
<img width="777" height="445" alt="rdf-grapher" src="https://github.com/user-attachments/assets/4bbe3547-8b26-4123-b205-8f2000c5ae3a" />

RDF Ontology

```
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix cantusindex:	<https://linkedmusic.ca/graphs/cantusindex/> .

cantusindex:Chant
	wdt:P407	"language of work or name" ;
	wdt:P136	"genre" ;
	wdt:P837	"day in year for periodic occurrence" ;
	wdt:P217	"inventory number" ;
	wdt:P144	cantusindex:Chant ;
	wdt:P629	cantusindex:Chant ;
	wdt:P6439	"has lyrics" ;
	wdt:P1899	cantusindex:Chant .
```

---

# Weimar Jazz Database
(Updated 26 March 2026)

Graph Visual
<img width="1284" height="1101" alt="rdf-grapher" src="https://github.com/user-attachments/assets/3ec42e5b-3cae-43c7-b075-d6c11ba49853" />

RDF Ontology

```
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix wjazzd:	<https://linkedmusic.ca/graphs/wjazzd/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
wjazzd:Composition	rdfs:label	"label" .
wjazzd:Composition	wdt:P136	"genre" ;
	wdt:P86	"composer" ;
	wdt:P144	"based on" .
wjazzd:Record	rdfs:label	"label" ;
	wdt:P264	"record label" ;
	wdt:P175	"performer" ;
	wdt:P577	"publication date" .
wjazzd:Solo	rdfs:label	"label" ;
	wdt:P826	"tonality" ;
	wdt:P361	wjazzd:Track ;
	wdt:P2550	wjazzd:Composition ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" ;
	wdt:P176	"manufacturer" ;
	wdt:P1725	"beats per minute" ;
	wdt:P3440	"time signature" .
wjazzd:Track	rdfs:label	"label" ;
	wdt:P361	wjazzd:Record ;
	wdt:P2550	wjazzd:Composition ;
	wdt:P10135	"recording date" ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" ;
	wdt:P4404	"MusicBrainz recording ID" .
```

---

# SIMSSA DB
(Updated 26 March 2026)

Graph Visual
<img width="1381" height="725" alt="rdf-grapher" src="https://github.com/user-attachments/assets/8d605af4-debe-4645-bd4d-b91aae3132cd" />

RDF Ontology

```
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix simssa:	<https://linkedmusic.ca/graphs/simssadb/> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
simssa:File	rdfs:label	"label" .
simssa:File	wdt:P144	simssa:Source ;
	wdt:P6243	simssa:Section ,
		simssa:Work .
simssa:GenreAsInType	rdfs:label	"label" .
simssa:Person	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P569	"date of birth" ;
	wdt:P570	"date of death" .
simssa:Section	rdfs:label	"label" .
simssa:Source	rdfs:label	"label" .
simssa:Work	rdfs:label	"label" ;
	wdt:P136	"genre" ;
	wdt:P2888	"exact match" ;
	wdt:P86	simssa:Person ;
	wdt:P527	simssa:Section ;
	wdt:P50	simssa:Person .
```

---

# CKG: APSearch (Arab Phonogram Search)
(Updated 21 June 2026)

The [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html) is the NFDI4Culture musicology aggregation, integrating data from multiple independent projects. We ingest three of its feeds, each into its own named graph in Virtuoso. This section covers the [**APSearch (Arab Phonogram Search)**](https://apsearch.org/) feed — an aggregator and search portal for Arabic phonogram recordings, published by the Berlin-Brandenburgische Akademie der Wissenschaften. The graph IRI is `<https://linkedmusic.ca/graphs/ckg-apsearch/>` and class URIs live under that namespace (`apsearch:Work`, etc.). The `cto:` prefix points to the [NFDI4Culture CTO ontology](https://nfdi4culture.de/ontology/).

Graph Visual
<!-- TODO: upload ~/Documents/Main/School/MasterDegree/DDMAL/GitHub/ckg-staging/ckg-apsearch.svg to GitHub and replace src below -->
<img alt="ckg-apsearch" src="TODO_UPLOAD_ckg-apsearch.svg" />

RDF Ontology

```
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix cto:	<https://nfdi4culture.de/ontology/> .
@prefix apsearch:	<https://linkedmusic.ca/graphs/ckg-apsearch/> .

apsearch:Work
	rdfs:label	"label" ;
	wdt:P31	"instance of" ;
	wdt:P123	"publisher" ;
	wdt:P275	"copyright license" ;
	wdt:P571	"inception" ;
	wdt:P953	"full work URL" ;
	cto:CTO_0001006	"is referenced in" ;
	cto:CTO_0001026	"has external classifier" .
```

---

# CKG: Detmolder Hoftheater
(Updated 21 June 2026)

The **Detmolder Hoftheater** (Detmold Court Theatre) feed of the [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html). The graph IRI is `<https://linkedmusic.ca/graphs/ckg-detmold/>` and class URIs live under that namespace (`detmold:Work`, etc.). The `cto:` prefix points to the [NFDI4Culture CTO ontology](https://nfdi4culture.de/ontology/).

Graph Visual
<!-- TODO: upload ~/Documents/Main/School/MasterDegree/DDMAL/GitHub/ckg-staging/ckg-detmold.svg to GitHub and replace src below -->
<img alt="ckg-detmold" src="TODO_UPLOAD_ckg-detmold.svg" />

RDF Ontology

```
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix cto:	<https://nfdi4culture.de/ontology/> .
@prefix detmold:	<https://linkedmusic.ca/graphs/ckg-detmold/> .

detmold:Person
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

detmold:Place
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

detmold:Work
	rdfs:label	"label" ;
	wdt:P31	"instance of" ;
	wdt:P123	"publisher" ;
	wdt:P571	"inception" ;
	cto:CTO_0001006	"is referenced in" ;
	cto:CTO_0001009	detmold:Person ;
	cto:CTO_0001011	detmold:Place .
```

---

# CKG: musiconn.performance
(Updated 21 June 2026)

The [**musiconn.performance**](https://performance.musiconn.de/) feed of the [Culture Knowledge Graph (CKG)](https://nfdi4culture.de/services/details/culture-knowledge-graph.html) — a research database for music performance history. The graph IRI is `<https://linkedmusic.ca/graphs/ckg-musiconn/>` and class URIs live under that namespace (`musiconn:Work`, etc.). The `cto:` prefix points to the [NFDI4Culture CTO ontology](https://nfdi4culture.de/ontology/). This is by far the largest of the three CKG feeds (~1.6M triples).

Graph Visual
<!-- TODO: upload ~/Documents/Main/School/MasterDegree/DDMAL/GitHub/ckg-staging/ckg-musiconn.svg to GitHub and replace src below -->
<img alt="ckg-musiconn" src="TODO_UPLOAD_ckg-musiconn.svg" />

RDF Ontology

```
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix cto:	<https://nfdi4culture.de/ontology/> .
@prefix musiconn:	<https://linkedmusic.ca/graphs/ckg-musiconn/> .

musiconn:Collection
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

musiconn:Event
	rdfs:label	"label" ;
	wdt:P31	"instance of" ;
	wdt:P123	"publisher" ;
	wdt:P275	"copyright license" ;
	wdt:P361	musiconn:Collection ;
	wdt:P585	"point in time" ;
	cto:CTO_0001006	"is referenced in" ;
	cto:CTO_0001009	musiconn:Person ;
	cto:CTO_0001010	musiconn:Organization ;
	cto:CTO_0001011	musiconn:Place ;
	cto:CTO_0001019	musiconn:Work , "has related item" ;
	cto:CTO_0001026	"has external classifier" .

musiconn:Organization
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

musiconn:Person
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

musiconn:Place
	rdfs:label	"label" ;
	wdt:P2888	"exact match" .

musiconn:Work
	rdfs:label	"label" ;
	wdt:P31	"instance of" ;
	wdt:P123	"publisher" ;
	wdt:P275	"copyright license" ;
	wdt:P361	musiconn:Collection ;
	cto:CTO_0001006	"is referenced in" ;
	cto:CTO_0001009	musiconn:Person ;
	cto:CTO_0001010	musiconn:Organization ;
	cto:CTO_0001019	musiconn:Event , musiconn:Work , "has related item" ;
	cto:CTO_0001026	"has external classifier" .
```

