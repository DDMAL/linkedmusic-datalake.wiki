# DIAMM 
(Updated 17 July 2025)

## Graph Visual
![467651380-6503ab65-35f0-46c2-901c-57f14608abd4](https://github.com/user-attachments/assets/3461dc0a-5d44-4344-bec5-904658641e0d)

## RDF Ontology
```SPARQL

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

