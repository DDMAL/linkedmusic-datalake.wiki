# Table of Contents
- [DIAMM](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#diamm)
- [The Session](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#the-session)
- [MusicBrainz](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#musicbrainz)
- [The Global Jukebox](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#the-global-jukebox)
- [Dig That Lick](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#dig-that-lick)
- [Cantus DB](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#cantus-db)
- [RISM](https://github.com/DDMAL/linkedmusic-datalake/wiki/LinkedMusic-Ontology-Separated-by-Subgraph/#rism)

# DIAMM 
(Updated 15 August 2025)

## Graph Visual
![diamm](https://github.com/user-attachments/assets/3f80a6e7-8795-4442-8214-0d95706ec46e)

## RDF Ontology
```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix diamm:	<https://linkedmusic.ca/graphs/diamm/> .
diamm:Composition	rdfs:label	"label" .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
diamm:Composition	wdt:P136	"genre" ;
	wdt:P361	diamm:Source ;
	wdt:P86	diamm:Person ,
		"composer" .
diamm:Archive	rdfs:label	"label" ;
	wdt:P11550	"RISM siglum" ;
	wdt:P131	diamm:City ;
	wdt:P2888	"exact match" ;
	wdt:P5504	"RISM ID" .
diamm:City	rdfs:label	"label" ;
	wdt:P131	diamm:Region ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" .
diamm:Country	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
diamm:Organization	rdfs:label	"label" ;
	wdt:P131	diamm:City ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" ;
	wdt:P1343	diamm:Source ;
	wdt:P31	"instance of" .
diamm:Person	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P5504	"RISM ID" ;
	wdt:P1343	diamm:Source ;
	wdt:P214	"VIAF cluster ID" ;
	wdt:P569	"date of birth" ;
	wdt:P570	"date of death" .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .
diamm:Person	skos:altLabel	"alt label" .
diamm:Region	rdfs:label	"label" ;
	wdt:P17	diamm:Country ;
	wdt:P2888	"exact match" .
diamm:Set	wdt:P217	"inventory number" ;
	wdt:P31	"instance of" .
diamm:Source	rdfs:label	"label" ;
	wdt:P88	diamm:Organization ,
		diamm:Person ;
	wdt:P131	diamm:City ;
	wdt:P361	diamm:Set ;
	wdt:P547	diamm:Person ;
	wdt:P941	diamm:Organization ,
		diamm:Person ;
	wdt:P276	diamm:Organization ,
		diamm:Archive ;
	wdt:P31	"instance of" ;
	wdt:P767	diamm:Person ;
	wdt:P123	diamm:Organization ,
		diamm:Person ;
	wdt:P127	diamm:Organization ,
		diamm:Person ;
	wdt:P825	diamm:Organization ,
		diamm:Person ;
	wdt:P61	diamm:Person ;
	wdt:P11603	diamm:Person ;
	wdt:P1535	diamm:Organization ,
		diamm:Person ;
	wdt:P2679	diamm:Person ;
	wdt:P859	diamm:Organization ,
		diamm:Person ;
	wdt:P655	diamm:Person ;
	wdt:P1071	diamm:Organization ;
	wdt:P98	diamm:Person ;
	wdt:P50	diamm:Organization ,
		diamm:Person ;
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
ts:Member	rdfs:label	"label" .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
ts:Session	wdt:P131	"located in the administrative territorial entity" ;
	wdt:P17	"country" ;
	wdt:P276	"location" ;
	wdt:P625	"coordinate location" .
ts:Events	rdfs:label	"label" ;
	wdt:P131	"located in the administrative territorial entity" ;
	wdt:P17	"country" ;
	wdt:P276	"location" ;
	wdt:P580	"start time" ;
	wdt:P582	"end time" ;
	wdt:P625	"coordinate location" .
ts:Tuneset	wdt:P527	ts:Tune ;
	wdt:P170	ts:Member ;
	wdt:P571	"inception" .
ts:Tune	rdfs:label	"label" .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .
ts:Tune	skos:altLabel	"alt label" ;
	wdt:P747	ts:TuneSetting .
ts:TuneSetting	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P3440	"time signature" .
ts:Recording	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P175	"performer" ;
	wdt:P658	ts:Tune .
```

# MusicBrainz 
(Updated 24 July 2025)

## Graph Visual
![470324424-c081af90-ba92-4771-97ca-fc56579d9a56](https://github.com/user-attachments/assets/73fc3a6f-73de-4a62-b1e2-5a5d58add230)

## RDF Ontology
```SPARQL

```

# The Global Jukebox 
(Updated 15 August 2025)

## Graph Visual
![globaljukebox](https://github.com/user-attachments/assets/7325b198-2ff1-47e5-b3b0-7af3405102dc)

## RDF Ontology

```SPARQL
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
@prefix gj:	<https://linkedmusic.ca/graphs/theglobaljukebox/> .
gj:Culture	rdfs:label	"label" .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
gj:Culture	wdt:P17	"country" ;
	wdt:P2888	"exact match" ;
	wdt:P361	"part of" ;
	wdt:P2341	"indigenous to" ;
	wdt:P2936	"language used" ;
	wdt:P4970	"alternative name" .
@prefix skos:	<http://www.w3.org/2004/02/skos/core#> .
gj:Culture	skos:altLabel	"alt label" .
gj:Ensemble	wdt:P136	"genre" ;
	wdt:P870	"instrumentation" ;
	wdt:P2596	gj:Culture .
gj:Instrument	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P2341	"indigenous to" ,
		gj:Culture ;
	wdt:P248	"stated in" .
gj:Minutage	rdfs:label	"label" ;
	wdt:P2596	gj:Culture ;
	wdt:P921	gj:Song .
gj:Parlametrics	rdfs:label	"label" ;
	wdt:P407	"language of work or name" ;
	wdt:P31	"instance of" ;
	wdt:P585	"point in time" ;
	wdt:P8546	"recording location" ;
	wdt:P1840	"investigated by" .
gj:Phonotactics	wdt:P921	gj:Song .
gj:Song	rdfs:label	"label" ;
	wdt:P136	"genre" ;
	wdt:P585	"point in time" ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" ;
	wdt:P2341	"indigenous to" ;
	wdt:P2596	gj:Culture ;
	wdt:P495	"country of origin" ;
	wdt:P10893	"recordist" .
gj:Source	rdfs:label	"label" ;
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
dtl:Solo	wdt:P361	dtl:Track ;
	wdt:P175	"performer" ;
	wdt:P870	"instrumentation" .
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
dtl:Track	rdfs:label	"label" ;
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
cdb:Source	rdfs:label	"label" .
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
cdb:Source	wdt:P276	"location" .
cdb:Chant	rdfs:label	"label" ;
	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P361	cdb:Source ;
	wdt:P366	"has use" ;
	wdt:P837	"day in year for periodic occurrence" .
```

# RISM
(Updated 15 August 2025)

## Graph Visual
![rism](https://github.com/user-attachments/assets/103a6399-1d45-458c-a45d-78c8d26a1e6e)

## RDF Ontology

```SPARQL
@prefix wdt:	<http://www.wikidata.org/prop/direct/> .
@prefix rism:	<https://linkedmusic.ca/graphs/rism/> .
rism:Exemplar	wdt:P86	rism:Person ;
	wdt:P276	rism:Institution ;
	wdt:P127	rism:Institution ,
		rism:Person ;
	wdt:P825	rism:Institution ,
		rism:Person ;
	wdt:P110	rism:Person ;
	wdt:P655	rism:Person ;
	wdt:P175	rism:Institution ,
		rism:Person ;
	wdt:P5202	rism:Person ;
	wdt:P98	rism:Person ;
	wdt:P872	rism:Institution ,
		rism:Person ;
	wdt:P6819	rism:Person .
@prefix rdfs:	<http://www.w3.org/2000/01/rdf-schema#> .
rism:Incipit	rdfs:label	"label" ;
	wdt:P2701	"file format" ;
	wdt:P3440	"time signature" .
rism:Source	rdfs:label	"label" ;
	wdt:P5059	rism:Source ;
	wdt:P826	"tonality" ;
	wdt:P136	"genre" ;
	wdt:P361	rism:Source ;
	wdt:P86	rism:Person ,
		rism:Institution ;
	wdt:P527	rism:Source ;
	wdt:P1922	rism:Incipit ;
	wdt:P276	rism:Institution ;
	wdt:P569	"date of birth" ;
	wdt:P570	"date of death" ;
	wdt:P767	rism:Person ;
	wdt:P123	rism:Person ,
		rism:Institution ;
	wdt:P127	rism:Institution ,
		rism:Person ;
	wdt:P825	rism:Institution ,
		rism:Person ;
	wdt:P859	rism:Person ;
	wdt:P110	rism:Person ;
	wdt:P655	rism:Person ;
	wdt:P175	rism:Institution ,
		rism:Person ;
	wdt:P1809	rism:Person ;
	wdt:P3931	rism:Institution ,
		rism:Person ;
	wdt:P5202	rism:Person ;
	wdt:P98	rism:Institution ,
		rism:Person ;
	wdt:P87	rism:Person ;
	wdt:P50	rism:Person ;
	wdt:P676	rism:Person ;
	wdt:P872	rism:Institution ,
		rism:Person ;
	wdt:P750	rism:Institution ,
		rism:Person ;
	wdt:P6819	rism:Person ,
		rism:Institution ;
	wdt:P12328	rism:Source .
rism:Place	rdfs:label	"label" .
rism:Subject	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
rism:Institution	rdfs:label	"label" ;
	wdt:P2888	"exact match" .
rism:Person	rdfs:label	"label" ;
	wdt:P2888	"exact match" ;
	wdt:P1038	rism:Person ;
	wdt:P26	rism:Person ;
	wdt:P3373	rism:Person ;
	wdt:P40	rism:Person ;
	wdt:P1889	rism:Person .
```
