# DIAMM 
(Updated 17 July 2025)

## Graph Visual
![467651380-6503ab65-35f0-46c2-901c-57f14608abd4](https://github.com/user-attachments/assets/3461dc0a-5d44-4344-bec5-904658641e0d)

## RDF Ontology
```SPARQL

```

# The Session 
(Updated 17 July 2025)

## Graph Visual
![467650429-6d3c9dc0-1b13-43a6-a489-76d459a4b790](https://github.com/user-attachments/assets/d7d1219f-d270-478f-9c57-8401a63b8864)

## RDF Ontology
```SPARQL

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

