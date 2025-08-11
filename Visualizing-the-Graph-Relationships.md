Having a visual of the relationships between entities within a graph is useful for both debugging graph structure and generating/debugging SPARQL queries. Once a graph structure is finalized, the visual will not need to be recreated and thus automation of this process would be overkill.

## 1. Find the general relationships between entities
Visualizing a graph first requires the general relationships between entities. In the [Virtuoso SPARQL endpoint](https://virtuoso.simssa.ca/), write the following SPARQL command
```SPARQL
CONSTRUCT {
  ?stype ?p ?otype .
}
WHERE {
  VALUES ?g { <<Graph URI>> }

  {
    SELECT DISTINCT ?stype ?p ?otype
    WHERE {
      {
        GRAPH ?g {
          ?s ?p ?o .
          ?s rdf:type ?stype .
          ?o rdf:type ?otype .
        }
      } UNION {
        GRAPH ?g {
          ?s rdfs:label ?o .
          ?s rdf:type ?stype .
          BIND(rdfs:label AS ?p)
          BIND("label" AS ?otype)
        }
      } UNION {
        GRAPH ?g {
          ?s skos:altLabel ?o .
          ?s rdf:type ?stype .
          BIND(skos:altLabel AS ?p)
          BIND("alt label" AS ?otype)
        }
      } UNION {
        GRAPH ?g {
          ?s ?p ?o .
          ?s rdf:type ?stype .
          FILTER(isLiteral(?o) || STRSTARTS(STR(?o), STR(wd:)))
        }
        {
          SELECT DISTINCT ?p ?otype
          WHERE {
            SERVICE <https://query.wikidata.org/sparql> {
              ?prop wikibase:directClaim ?p .
              ?prop rdfs:label ?otype .
              FILTER(LANG(?otype) = "en")
            }
          }
        }
      }
    }
  }
}
```

e.g., for DIAMM:
```SPARQL
CONSTRUCT {
  ?stype ?p ?otype .
}
WHERE {
  VALUES ?g { diamm: }

  {
    SELECT DISTINCT ?stype ?p ?otype
    WHERE {
      {
        GRAPH ?g {
          ?s ?p ?o .
          ?s rdf:type ?stype .
          ?o rdf:type ?otype .
        }
      } UNION {
        GRAPH ?g {
          ?s rdfs:label ?o .
          ?s rdf:type ?stype .
          BIND(rdfs:label AS ?p)
          BIND("label" AS ?otype)
        }
      } UNION {
        GRAPH ?g {
          ?s skos:altLabel ?o .
          ?s rdf:type ?stype .
          BIND(skos:altLabel AS ?p)
          BIND("alt label" AS ?otype)
        }
      } UNION {
        GRAPH ?g {
          ?s ?p ?o .
          ?s rdf:type ?stype .
          FILTER(isLiteral(?o) || STRSTARTS(STR(?o), STR(wd:)))
        }
        {
          SELECT DISTINCT ?p ?otype
          WHERE {
            SERVICE <https://query.wikidata.org/sparql> {
              ?prop wikibase:directClaim ?p .
              ?prop rdfs:label ?otype .
              FILTER(LANG(?otype) = "en")
            }
          }
        }
      }
    }
  }
}
```

Download the results as turtle (this option will only appear once you have written a query containing "CONSTRUCT").

## 2. Remove Language Labels From the TTL file
Open the TTL from [Step 1](#1-find-the-general-relationships-between-entities) into the text editor of your choice.

Replace all instances of `@en` with nothing. 

## 3. Generate the graph visual
Copy the output from [Step 2](#2-reformat-the-data-into-valid-rdf) and paste it into [RDF Grapher](https://www.ldf.fi/service/rdf-grapher). 

Make sure the "From format:" is set to "Turtle" and the "To format:" is set to "SVG". If the dataset is large, it may be prudent to check the "Send form as HTTP POST (needed for large RDF data):" option.

Click "Visualize" to generate the graph visual.

## 4. Alternative Query to Generate Graph Ontology

```SPARQL
PREFIX rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd:  <http://www.w3.org/2001/XMLSchema#>
PREFIX owl:  <http://www.w3.org/2002/07/owl#>
PREFIX wd:   <http://www.wikidata.org/entity/>
CONSTRUCT {
  ?property a rdf:Property ;
            rdfs:domain ?domain ;
            rdfs:range ?range .
  ?class a rdfs:Class .
  wd:Entity a rdfs:Class .
}
WHERE {
VALUES ?g {<<GRAPH URI>>}
  {
    GRAPH ?g {
      ?instance rdf:type ?class .
    }
  }
  UNION
  {
    GRAPH ?g {
      ?subject ?property ?object .
      ?subject rdf:type ?domain .
      OPTIONAL {
        ?object rdf:type ?oType .
      }
    }
    # Determine range
    BIND(
      IF(
        isIRI(?object),
        IF(
          STRSTARTS(STR(?object), "http://www.wikidata.org/entity/"),
          wd:Entity,
          COALESCE(?oType, owl:Thing)
        ),
        IF(
          isLiteral(?object),
          COALESCE(datatype(?object), rdfs:Literal),
          UNDEF
        )
      ) AS ?range
    )
  }
}
```

### 4.1 Experimental SPARQL Query
This SPARQL query should theoretically be quicker at generating the ontology, but it has not been tested

```SPARQL
PREFIX rdf:  <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX xsd:  <http://www.w3.org/2001/XMLSchema#>
PREFIX owl:  <http://www.w3.org/2002/07/owl#>
PREFIX wd:   <http://www.wikidata.org/entity/>
CONSTRUCT {
  ?property a rdf:Property ;
            rdfs:domain ?domain ;
            rdfs:range ?range .
  ?class a rdfs:Class .
  wd:Entity a rdfs:Class .
}
WHERE {
  GRAPH <GRAPH_URI> {
    {
      SELECT DISTINCT ?class WHERE {
        ?instance rdf:type ?class .
      }
    }
    UNION
    {
      SELECT DISTINCT ?domain ?property ?range WHERE {
        ?subject ?property ?object .
        ?subject rdf:type ?domain .
        OPTIONAL {
          ?object rdf:type ?oType .
        }
        # Determine range
        BIND(
          IF(
            isIRI(?object),
            IF(
              STRSTARTS(STR(?object), "http://www.wikidata.org/entity/"),
              wd:Entity,
              COALESCE(?oType, owl:Thing)
            ),
            IF(
              isLiteral(?object),
              COALESCE(datatype(?object), rdfs:Literal),
              UNDEF
            )
          ) AS ?range
        )
      }
    }
  }
}
```

# Ontology Graph Visualizations

- [MusicBrainz](https://private-user-images.githubusercontent.com/65309965/470324424-c081af90-ba92-4771-97ca-fc56579d9a56.svg?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQ5MjEzMzIsIm5iZiI6MTc1NDkyMTAzMiwicGF0aCI6Ii82NTMwOTk2NS80NzAzMjQ0MjQtYzA4MWFmOTAtYmE5Mi00NzcxLTk3Y2EtZmM1NjU3OWQ5YTU2LnN2Zz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MTElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODExVDE0MDM1MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWEyZDQwYmYxYmJlMTM1OTNmZTYyZDNmZTJhMWM5MzE1NjRiMzI2MDU1NWRhZjgxMTlhZTM1ZGQyMTUyOThmYTgmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.ax73BNSsFivdRYoLCKcfvsImT7aiNVlZ5Ng3KiYEchE) (Updated 24 July 2025)
- [DIAMM](https://private-user-images.githubusercontent.com/65309965/467651380-6503ab65-35f0-46c2-901c-57f14608abd4.svg?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQ5MjE2MjIsIm5iZiI6MTc1NDkyMTMyMiwicGF0aCI6Ii82NTMwOTk2NS80Njc2NTEzODAtNjUwM2FiNjUtMzVmMC00NmMyLTkwMWMtNTdmMTQ2MDhhYmQ0LnN2Zz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MTElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODExVDE0MDg0MlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTljZGVhZTJhOWNjNGJjZTViYmE5MTExYWYzNDNiMTBiZTFjYjM0Mzc0ZTUwY2FiNDk2NGNjZWQzZjU1YjlmMDUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.cYEuiMABfgRtO7-zX4CGi3gp9V485YyVqodYaGemwL4) (Updated 17 July 2025)
- [Dig That Lick](https://private-user-images.githubusercontent.com/115602101/462579684-02fbccd5-23cf-4f9c-8fc2-aebb075507f4.svg?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQ5MjE0MDQsIm5iZiI6MTc1NDkyMTEwNCwicGF0aCI6Ii8xMTU2MDIxMDEvNDYyNTc5Njg0LTAyZmJjY2Q1LTIzY2YtNGY5Yy04ZmMyLWFlYmIwNzU1MDdmNC5zdmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwODExJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDgxMVQxNDA1MDRaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT00NjU4ZDAzZGMzYzJhN2YzMjBkZDEyM2I2ZTZlMTFkNjcxMDg2ZDQ2MzhlNzRiODFjYmU0MDY1NTc1NDFhOGU0JlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.cl8WzUTYkEyYP-s8_GwiXUITXNllro2kNazTgBSJQU8) (Updated 3 July 2025)
- [The Session](https://private-user-images.githubusercontent.com/65309965/467650429-6d3c9dc0-1b13-43a6-a489-76d459a4b790.svg?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQ5MjE1MjQsIm5iZiI6MTc1NDkyMTIyNCwicGF0aCI6Ii82NTMwOTk2NS80Njc2NTA0MjktNmQzYzlkYzAtMWIxMy00M2E2LWE0ODktNzZkNDU5YTRiNzkwLnN2Zz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MTElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODExVDE0MDcwNFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTY0YTU2ZmM2NmQ3NTcwOTMzZTA3MzM3MWE2M2FjNjliYTJkN2NkOTlkNDNhN2VjZTg0MGZkMWExZGE3ZjZmMjAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.cmtojc4zgpHVxQ0pQJ4t2_EGzUB6yN6wYw0MYOABu9U) (Updated 17 July 2025)
- [The Global Jukebox](https://private-user-images.githubusercontent.com/65309965/467650655-291ac370-7ab5-41a4-a4f8-f623cfb6b57f.svg?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTQ5MjE1NTMsIm5iZiI6MTc1NDkyMTI1MywicGF0aCI6Ii82NTMwOTk2NS80Njc2NTA2NTUtMjkxYWMzNzAtN2FiNS00MWE0LWE0ZjgtZjYyM2NmYjZiNTdmLnN2Zz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA4MTElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwODExVDE0MDczM1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWExYjZhZGQ0YWUwOGM2YTU3ZTQyYWJmZDE1ODc0MTQ2ZmJmNjcxOTkwMDNlMzBlMGQ1ZjBkZjQwY2YwYWNkMTcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.V_9nT-QNV2LHCTEewQ79hYzczYEOUa62q84GnZlAgnc) (Updated 17 July 2025)

