Having a visual of the relationships between entities within a graph is useful for both debugging graph structure and generating/debugging SPARQL queries. Once a graph structure is finalized, the visual will not need to be recreated and thus automation of this process would be overkill.

## 1. Find the general relationships between entities
Visualizing a graph first requires the general relationships between entities. In the Virtuoso SPARQL endpoint, use the command 
```SPARQL
SELECT DISTINCT ?stype ?p ?otype
WHERE {
  {
    GRAPH <<GRAPH IRI>> {
      ?s ?p ?o .
      ?s rdf:type ?stype .
      ?o rdf:type ?otype .
    }
  } UNION {
    GRAPH <<GRAPH IRI>> {
      ?s rdfs:label ?o .
      ?s rdf:type ?stype .
      BIND(rdfs:label AS ?p)
      BIND("label" as ?otype)
    }
  } UNION {
    GRAPH <<GRAPH IRI>> {
      ?s skos:altLabel ?o .
      ?s rdf:type ?stype .
      BIND(skos:altLabel AS ?p)
      BIND("alt label" as ?otype)
    }
  } UNION {
    GRAPH <<GRAPH IRI>> {
      ?s ?p ?o .
      ?s rdf:type ?stype .
      FILTER(isLiteral(?o) || STRSTARTS(STR(?o), STR(wd:)))
    }

    {
      SELECT ?p ?otype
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
```

e.g., for DIAMM:
```SPARQL
SELECT DISTINCT ?stype ?p ?otype
WHERE {
  {
    GRAPH diamm: {
      ?s ?p ?o .
      ?s rdf:type ?stype .
      ?o rdf:type ?otype .
    }
  } UNION {
    GRAPH diamm: {
      ?s rdfs:label ?o .
      ?s rdf:type ?stype .
      BIND(rdfs:label AS ?p)
      BIND("label" as ?otype)
    }
  } UNION {
    GRAPH diamm: {
      ?s skos:altLabel ?o .
      ?s rdf:type ?stype .
      BIND(skos:altLabel AS ?p)
      BIND("alt label" as ?otype)
    }
  } UNION {
    GRAPH diamm: {
      ?s ?p ?o .
      ?s rdf:type ?stype .
      FILTER(isLiteral(?o) || STRSTARTS(STR(?o), STR(wd:)))
    }

    {
      SELECT ?p ?otype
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
```

Download the results as a TSV.

## 2. Reformat the data into valid RDF
Open the TSV from [Step 1](#1-find-the-general-relationships-between-entities) into Visual Studio Code.

Replace the first line (column headers) with the following prefixes:
```ttl
@prefix wdt: <http://www.wikidata.org/prop/direct/> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix skos: <http://www.w3.org/2004/02/skos/core#> .
@prefix <GRAPH PREFIX>: <<GRAPH IRI>> .
``` 

e.g., for DIAMM:
```ttl
@prefix wdt: <http://www.wikidata.org/prop/direct/> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix skos: <http://www.w3.org/2004/02/skos/core#> .
@prefix diamm: <https://linkedmusic.ca/graphs/diamm/> .
``` 

Delete blank line at the end of the file.

Go to `Edit > Replace` to open the Find/Replace menu. Make sure "Use Regular Expression" (the third checkbox with the symbol `.*`) is checked.

Use `(?<!\.)$` as the regex pattern to find the end of each line.

Use ` .` as the replacement to add a space and a period at the end of each line.

Perform another replacement with `@en` as the regex pattern and nothing as the replacement to remove the `@en` from the end of literals.

You now have a valid Turtle file.

## 3. Generate the graph visual
Copy the output from [Step 2](#2-reformat-the-data-into-valid-rdf) and paste it into [RDF Grapher](https://www.ldf.fi/service/rdf-grapher). 

Make sure the "From format:" is set to "Turtle" and the "To format:" is set to "SVG". If the dataset is large, it may be prudent to check the "Send form as HTTP POST (needed for large RDF data):" option.

Click "Visualize" to generate the graph visual.