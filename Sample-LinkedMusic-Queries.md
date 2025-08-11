As of 4 July 2025, this information is being recorded in a [Google Sheet](https://docs.google.com/spreadsheets/d/1bN7N1zkJE-s-JqUNECap6FgMBYGZy8iJIBxan_cP084/edit?usp=sharing).

## Challenges ##

| Challenge | Definition | Example Queries |
|-|-|-|
| Challenge 1 | Find anything you can find via the database's website. | [Sample Queries](#challenge-1) |
| Challenge 2 | Find anything you can find beyond what you can find on the website because you have a full access to the database. | [Sample Queries](#challenge-2) |
| Challenge 3 | Find anything you can find with the database plus using the information in Wikidata, e.g., the gender of the musician. | [Sample Queries](#challenge-3) |
| Challenge 4 | Find anything across different databases and Wikidata. | [Sample Queries](#challenge-4) |

## Challenge 1 ##
### Find anything you can find via the database's website. ###

<table>

<tr>
<td> Database </td> <td> Query </td> <td> SPARQL </td>
</tr>

<tr>
<td> DIAMM </td>
<td> Find all compositions in DIAMM that are composed by Guillaume de Machaut </td>
<td>

```SPARQL
SELECT ?composition
WHERE {
  GRAPH diamm: {
    ?composer wdt:P2888 wd:Q200580 .
    ?composition wdt:P86 ?composer .
  }
}
```

</td>
</tr>

<tr>
<td> The Session </td>
<td> Find all sessions in France in The Session  </td>
<td>

```SPARQL
SELECT ?session
WHERE {
  GRAPH ts: {
    ?session a ts:Session ;
             wdt:P17 wd:Q142 .
  }
}
```

</td>
</tr>

<tr>
<td> MusicBrainz </td>
<td> Find all MusicBrainz recordings made by Taylor Swift </td>
<td>

```SPARQL
SELECT ?recording
WHERE {
  GRAPH mb:{
     ?artist a mb:Artist .
     ?artist wdt:P2888 wd:Q26876 .
     ?recording a mb:Recording .
     ?recording wdt:P175 ?artist .
    }
}
```
</td>
</tr>

<tr>
<td> The Global Jukebox </td>
<td> Find all Ethiopian songs in The Global Jukebox </td>
<td>

```SPARQL
SELECT ?song ?songLabel
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/theglobaljukebox/> {
    ?song rdf:type gj:Song .
    ?song wdt:P495 wd:Q115 .
    OPTIONAL { ?song rdfs:label ?songLabel . }
  }
}
```

</td>
</tr>

<tr>
<td> Dig That Lick (DTL1000) </td>
<td> Find all solos in Dig That Lick </td>
<td> 

```SPARQL
SELECT ?solo
WHERE {
  GRAPH <https://linkedmusic.ca/graphs/dig-that-lick/> {
     ?solo rdf:type dtl:Solo
  }
}

```
</td>
</tr>

</table>

## Challenge 2 ##
### Find anything you can find beyond what you can find on the website because you have a full access to the database. ###

<table>
<tr>
<td> Database </td> <td> Query </td> <td> SPARQL </td>
</tr>
<tr>
<td> DIAMM </td>
<td> Find all DIAMM archives and sort them by the number of sources that they contain  </td>
<td>

```SPARQL
SELECT ?archive (COUNT(?source) AS ?sourceCount)
WHERE {
    ?archive a diamm:Archive  .
    OPTIONAL {
        ?source a diamm:Source ;
                       wdt:P276 ?archive  .
    }
}
GROUP BY ?archive
ORDER BY DESC(?sourceCount)
```

</td>
</tr>
<tr>
<td> The Session </td>
<td> Find all the different time signatures for jigs in The Session  </td>
<td>

```SPARQL
SELECT DISTINCT ?timeSignature
WHERE {
  ?tune a ts:Tune .
  ?tune wdt:P747 ?tuneSetting .
  ?tuneSetting wdt:P136 wd:Q1079270 .
  ?tuneSetting wdt:P3440 ?timeSignature .
}
ORDER BY ?timeSignature
```

</td>
</tr>
<tr>
<td> MusicBrainz </td>
<td> Find all bands that share at least two members with Radiohead in MusicBrainz </td>
<td>

```SPARQL
SELECT ?band (COUNT(DISTINCT ?sharedMember) AS ?sharedMemberCount)
WHERE {
  ?radiohead a mb:Artist  ;
                      wdt:P2888 wd:Q44190 .
  ?radiohead wdt:P527 ?radiomember .
  
  ?band a mb:Artist ;
        wdt:P527 ?radiomember ;
        wdt:P527 ?sharedMember .
  
  ?radiohead wdt:P527 ?sharedMember .
  FILTER(?band != ?radiohead)

} GROUP BY ?band ?bandLabel
HAVING (COUNT(DISTINCT ?sharedMember) >= 2)
ORDER BY DESC(?sharedMemberCount)

```
</td>
</tr>
<tr>
<td> The Global Jukebox </td>
<td> Find all Global Jukebox cultures that have at least one song with flute instrumentation </td>
<td>

```SPARQL
SELECT DISTINCT ?culture
WHERE {
  ?song a gj:Song .
  ?song wdt:P2596 ?culture .
  ?song wdt:P870 wd:Q11405 .
  ?culture a gj:Culture .
}
```
</td>
</tr>
<tr>
<td> Dig That Lick (DTL1000) </td>
<td> Find all tracks in Dig That Lick recorded in New York City  </td>
<td>

```SPARQL
SELECT DISTINCT ?track
WHERE {
  GRAPH dtl: {
    ?track a dtl:Track .
    ?track wdt:P8546 wd:Q60 .
  }
}
```

</td>
</tr>

</table>
  
## Challenge 3 ##  
### Find anything you can find with the database plus using the information in Wikidata, e.g., the gender of the musician. ###
    
<table>
<tr>
 <td> Database </td> <td> Query </td> <td> SPARQL </td>
</tr>
<tr>
<td> DIAMM </td>
<td> Find archives in DIAMM with an inception after 1900  </td>
<td>

```SPARQL
SELECT DISTINCT ?archive
WHERE {
  GRAPH diamm: {
    ?archive a diamm:Archive ;
             wdt:P2888 ?archiveWikidata .
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?archiveWikidata wdt:P571 ?inceptionDate .
    FILTER (YEAR(?inceptionDate) > 1900)
  }
```

</td>
</tr>
<tr>
<td> The Session </td>
<td> Find the capital city of the country with the most sessions </td>
<td>

```SPARQL
SELECT ?capitalCity ?capitalCityLabel
WHERE {
  {
    SELECT ?country (COUNT(?session) AS ?sessionCount)
    WHERE {
      GRAPH ts: {
        ?session a ts:Session .
        ?session wdt:P17 ?country .
      }
    }
    GROUP BY ?country
    ORDER BY DESC(?sessionCount)
    LIMIT 1
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?country wdt:P36 ?capitalCity .
    ?capitalCity rdfs:label ?capitalCityLabel .
    FILTER (LANG(?capitalCityLabel) = "en")
  }
}
```
</td>
</tr>
<tr>
<td> MusicBrainz </td>
<td> What’s the average number of record labels that female singers in MusicBrainz have signed with? </td>
<td>

```SPARQL
SELECT (AVG(?labelCount) AS ?averageLabelsPerSinger)
WHERE {
  {
    SELECT ?artist (COUNT(DISTINCT ?label) AS ?labelCount)
    WHERE {
      GRAPH mb: {
        ?artist a mb:Artist .
        ?artist wdt:P2888 ?artistWikidata .
        ?artist wdt:P264 ?label .
        ?artist wdt:P21 wd:Q6581072 .
      }
      SERVICE <https://query.wikidata.org/sparql> {
        ?artistWikidata wdt:P106 wd:Q177220 . 
      }
    }
    GROUP BY ?artist
  }
}
```
</td>
</tr>
<tr>
<td> The Global Jukebox </td>
<td> Find all Global Jukebox songs from Africa </td>
<td>

```SPARQL
SELECT DISTINCT ?song
WHERE {
  GRAPH gj: {
    ?song a gj:Song .
    ?song wdt:P2596 ?culture .
    ?culture wdt:P17 ?country .
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?country wdt:P30 wd:Q15 . # QID for Africa
  }
}
```
</td>
</tr>
<tr>
<td> Dig That Lick (DTL1000) </td>
<td> Count how many solos were done by artists of each gender in Dig That Lick </td>
<td>

```SPARQL
SELECT ?gender (COUNT(?solo) AS ?soloCount)
WHERE {
  GRAPH dtl: {
    ?solo a dtl:Solo ;
          wdt:P175 ?artist .
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?artist wdt:P21 ?gender . # P21 is "sex or gender"
  }
}
GROUP BY ?gender
```
</td>
</tr>
</table>

## Challenge 4 ##
### Find anything across different databases and Wikidata. ###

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
