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