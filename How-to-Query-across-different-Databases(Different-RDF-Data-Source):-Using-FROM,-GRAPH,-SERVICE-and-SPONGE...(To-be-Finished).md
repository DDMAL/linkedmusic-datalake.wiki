## Query across different external SPARQL endpoints

### Federated Queries
If one wants to query similar entities from different external databases, for example, to check Pride and Prejudice across DBPedia and Wikidata:
```
PREFIX dbpedia-owl: <http://dbpedia.org/ontology/>
PREFIX wd: <http://www.wikidata.org/entity/>
PREFIX wdt: <http://www.wikidata.org/prop/direct/>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
SELECT *
WHERE {
  SERVICE <http://dbpedia.org/sparql> {
    ?dbpediaBook a dbpedia-owl:Book .
    ?dbpediaBook dbpedia-owl:author ?dbpediaAuthor .
    ?dbpediaBook dbpedia-owl:literaryGenre ?dbpediaGenre .
    ?dbpediaBook rdfs:label "Pride and Prejudice"@en .
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?wikidataBook wdt:P50 ?wikidataAuthor .
    ?wikidataBook wdt:P136 ?wikidataGenre .
    ?wikidataBook wdt:P1476 "Pride and Prejudice"@en .
  }
}
LIMIT 10
```
--As to the codes as above，we change those into:
```
PREFIX dbpedia-owl: <http://dbpedia.org/ontology/>
PREFIX wd: <http://www.wikidata.org/entity/>
PREFIX wdt: <http://www.wikidata.org/prop/direct/>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
SELECT *
WHERE {
  SERVICE <http://dbpedia.org/sparql> {
    ?dbpediaBook a dbpedia-owl:Book .
    ?dbpediaBook dbpedia-owl:author ?dbpediaAuthor .
    ?dbpediaBook dbpedia-owl:literaryGenre ?dbpediaGenre .
    ?dbpediaBook rdfs:label ?Title_dbp .
    FILTER CONTAINS(LCASE(?Title_dbp), "pride")
  }
  SERVICE <https://query.wikidata.org/sparql> {
    ?wikidataBook wdt:P50 ?wikidataAuthor .
    ?wikidataBook wdt:P136 ?wikidataGenre .
    ?wikidataBook wdt:P1476 ?Title_wiki .
    FILTER CONTAINS(LCASE(?Title_wiki), "prejudice")
  }
  FILTER (STR(?Title_dbp) = STR(?Title_wiki))
}
LIMIT 100
```