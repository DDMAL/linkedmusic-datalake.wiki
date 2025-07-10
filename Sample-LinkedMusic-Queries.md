As of 4 July 2025, this information is being recorded in a [Google Sheet](https://docs.google.com/spreadsheets/d/1bN7N1zkJE-s-JqUNECap6FgMBYGZy8iJIBxan_cP084/edit?usp=sharing).

## 1. Find anything you can find via the database's website. ##

### The Session
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td> Sessions in The Session taking place in Montreal  </td>
<td>

```SPARQL
SELECT DISTINCT ?session
WHERE {
  GRAPH ts: {
    ?session a ts:Session ; # find Sessions
        wdt:P131 wd:Q340 . # located in Montreal
  }
}
```

</td>
<td>
Self-explanatory
</td>
</tr>
<tr>
<td> Find all strathspeys in D Major  </td>
<td>

```SPARQL
SELECT DISTINCT ?tune ?tuneLabel
WHERE {
    GRAPH ts: {
      ?tune wdt:P747 ?setting . # find tune settings
      ?setting wdt:P136 wd:Q355247 . # that are strathspeys
      ?setting wdt:P826 wd:Q1124006 . # in D major
      ?tune rdfs:label ?tuneLabel . # get tune names
    }
}
```

</td>
<td>
Self-explanatory
</td>
</tr>


</table>

### The Global Jukebox
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td> All Songs in The Global Jukebox from Ethiopia </td>
<td>

```SPARQL
SELECT DISTINCT ?songLabel ?song ?cultureLabel ?culture
WHERE {
  GRAPH gj: {
    ?song wdt:P495 wd:Q115. #songs from Ethiopia
    ?song wdt:P2596 ?culture . #culture song is from
    ?culture rdfs:label ?cultureLabel ;
        a gj:Culture .
    ?song rdfs:label ?songLabel;
        a gj:Song .
  }
}
```

</td>
<td> Self-explanatory </td>
</tr>
<tr>
<td>
Return all the different instruments used by ensembles in the Global Jukebox
</td>
<td>

```SPARQL
SELECT DISTINCT ?instrument WHERE {
 ?ensemble a gj:Ensemble .
 ?ensemble wdt:P870 ?instrument .
}
```

</td>
<td>
Note that these instruments are not of type Instrument, as The Global Jukebox database only provided names of instruments and no IDs in their Ensembles dataset.
</td>
</tr>
</table>

### Dig That Lick (DTL1000)
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td></td> <td></td> <td></td>
</tr>

</table>

### DIAMM
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td>All sources held in archives in Paris</td>
<td>

```SPARQL
SELECT ?s ?sLabel
WHERE {
  GRAPH diamm: {
    ?s a diamm:Source;
      wdt:P276 ?a;
      rdfs:label ?sLabel .
    ?a a diamm:Archive;
      wdt:P131/wdt:P2888 wd:Q90.
  }
}
```

</td> <td></td>
</tr>

</table>

### SIMSSA Database
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td></td> <td></td> <td></td>
</tr>

</table>

### MusicBrainz
<table>

<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>

<tr>
<td></td> <td></td> <td></td>
</tr>

</table>
    
## 2. Find anything you can find beyond what you can find on the website because you have a full access to the database. ##

### Dig That Lick (DTL1000)
<table>
<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>
<tr>
<td> Songs in Dig That Lick recorded in New York City  </td>
<td>

```SPARQL
SELECT DISTINCT ?trackname
WHERE {
  GRAPH dtl: {
    ?track wdt:P8546 wd:Q60 . # find tracks recorded in NYC
    ?track rdfs:label ?trackname . # find track names
  }
}
```

</td>
<td>
Dig That Lick only allows searching for musical patterns. It is impossible to filter by location.
</td>
</tr>
<tr>
</table>

### The Session
<table>
<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>
<tr>
<td> Different time signatures for jigs in The Session  </td>
<td>

```SPARQL
SELECT DISTINCT ?timeSigs 
WHERE{
 ?jig wdt:P136 wd:Q1079270. #find all jigs
 ?jig wdt:P3440 ?timeSigs    #find all time signatures
}
```

</td>
<td>
The Session lets you search for tunes, and for genres such as jigs, but you can't search for time signatures.
</td>
</tr>
<tr>
<td> Find all tunes that have been recorded on the same album as "The Mason’s Apron" in the Session  </td>
<td>

```SPARQL
SELECT DISTINCT ?otherTune ?otherTuneLabel WHERE {
  ?tune a ts:Tune .
  ?tune rdfs:label ?label .
  FILTER(CONTAINS(LCASE(STR(?label)), "mason's apron"))

  ?album wdt:P527 ?tune .
  ?album wdt:P527 ?otherTune .
  FILTER(?otherTune != ?tune)

  ?otherTune rdfs:label ?otherTuneLabel .
}
```

</td>
<td>
The Session displays this information on Tune pages.
</td>
</tr>
<tr>
</table>
    
## 3. Find anything you can find with the database plus using the information in Wikidata, e.g., the gender of the musician. ##
    
<table>
<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>
<tr>
<td> Archives in DIAMM with an inception after 1900  </td>
<td>

```SPARQL
SELECT ?archive ?archiveName ?archiveID ?archiveInception
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/diamm/> {
    ?archive a diamm:Archive;
      wdt:P2888 ?archiveID;
      rdfs:label ?archiveName .
  }

  SERVICE <https://query.wikidata.org/sparql> {
    ?archiveID wdt:P571 ?archiveInception .
  }

  FILTER (?archiveInception >= "1900-01-01T00:00:00Z"^^xsd:dateTime)
}
LIMIT 100
```

</td>
<td>
Queries involving WikiData take a long time. This query currently times out when run through the Virtuoso SPARQL endpoint and must be run in the ISQL prompt in the terminal.
</td>
</tr>
<tr>
</table>

## 4. Find anything across different databases and Wikidata. ##

### 4.1 Across two databases ###

<table>
<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>
<tr>
<td> Full recordings of songs with Charlie Parker as soloist </td>
<td>

```SPARQL
SELECT DISTINCT ?trackname ?song ?solo
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/dig-that-lick/> {
    ?solo wdt:P175 wd:Q103767 .
    ?solo wdt:P361 ?track .
    ?track rdfs:label ?trackname .
    ?track wdt:P2888 ?trackID .
  }
  GRAPH <https://musicbrainz.org/>{
    ?song wdt:P2888 ?trackID .
  }
}
LIMIT 100
```

</td>
<td>
Targets MusicBrainz (recordings) and Dig That Lick (jazz solos). Caveat: you still have to look through the various recordings of each song to find the one with the target solo.
</td>

</tr>
<tr>
<td> Songs from countries where there are sessions </td>
<td>

```SPARQL
SELECT DISTINCT ?country ?song ?songLabel
WHERE {

?session wdt:P17 ?country. # find countries where there are Sessions
?session rdf:type ts:Session.
?song wdt:P495 ?country. # find songs from those countries
?song rdf:type gj:Song.
?song rdfs:label ?songLabel. # find song names


}
```

</td>
<td>
Targets The Session (sessions) and Global Jukebox (songs).
</td>

</tr>

</table>




### 4.2 Across three or more databases ###

<table>
<tr>
<td> Query </td> <td> SPARQL </td> <td> Notes </td>
</tr>
<tr>
<td> Recordings of songs found in Irish and Jazz circles.  </td>
<td>

```SPARQL
SELECT DISTINCT ?trackTitle ?track ?solo ?work
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/thesession/> {
     ?track rdfs:label ?trackTitle .
  }
  GRAPH <https://linkedmusic.ca/graphs/dig-that-lick/> {
     ?lick rdfs:label ?trackTitle .
     ?lick wdt:P2888 ?trackID .
     ?solo wdt:P361 ?lick .
  }
  GRAPH <https://musicbrainz.org/> {
    ?work wdt:P2888 ?trackID .
 }
}
```

</td>
<td>
Targets MusicBrainz (recordings) and Dig That Lick (jazz) and The Session (Irish music). Caveat: due to current limitations with reconciliation, some results display different songs of the same name.
</td>
</tr>
</table>

### 4.3 Across two or more databases and Wikidata ###


***


## NLP2SPARQL ##

This section contains a list of sample queries that could not be done without LinkedMusic. They either query across multiple databases or offer search functionality that does not currently exist in the original database. The formulation of these queries should require no technical experience or background.

| Query | Notes |
| -------- | ------- |
| Give me a list of Sessions that took place in Greece. | As of 16 June 2025, The Session does not support location-based queries. When you filter sessions with the keyword 'Greece,' sessions in the USA and Austria are returned as well. |
| Find all album cover arts for albums released in 1959 that were released by surf rock bands. | Cover Art Archive + MusicBrainz (and others) |
| Return all Proper chants composed in Southern France that are in mixolydian mode | The LLM may have to clarify the definition of 'Southern France' |
| Are there manuscripts on DIAMM and Cantus Database? | ... |
| What genres are on Cantus Database as well as DIAMM? | DIAMM considers a number of things genres that CDB doesn't, or is folded in specifically under another CDB genre, ex. propers | 
| What items from [Seville/Spain] are affiliated with women? | (nunnery, scribe, matroness) |
| What items in DIAMM and Cantus DB are related in any way to [place]? | Will net origin, holding, transmission, selling, etc. |
| What items have external links on both databases? What items have IIIF manifests? | not all pages have both, etc | 


***
