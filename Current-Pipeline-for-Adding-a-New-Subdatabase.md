# 1. Retrieve a data dump of the target database

# 2. Reformat the data dump as needed

# 3. Reconcile the data to Wikidata

We currently use [OpenRefine](https://openrefine.org/) to semi-automatically reconcile items to Wikidata entities (QIDs). 

Refer to [[Data Reconciliation Guidelines]] for general notes, tips, and tricks.

# 4. Convert the reconciled data to RDF for general notes, tips, and tricks.

Refer to [[RDF Conversion Guidelines]]

# 5. Import the RDF files to Virtuoso

Refer to [[Importing and Updating Data on Virtuoso]] for a step by step guide on importing and updating data on Virtuoso.

# 6. Generate a visual of the new subgraph ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

# 7. Review the visual, perform test SPARQL queries, update as needed

In order to ensure the ontology makes sense, it is important to carefully review the graph visual and RDF property mappings for consistency and clarity. Because one goal is to standardize the ontology, make sure each new subgraph's ontology follows the mappings laid out by previous subgraph mappings when possible.

# 8. Generate a visual of the full LinkedData ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

Make sure to chain all subgraph ontologies when using [RDF Grapher](https://www.ldf.fi/service/rdf-grapher) to generate the visual.

# 9. Update the NLQ2SPARQL Context

Because the [[NLQ2SPARQL Context]] contains the full graph ontology, it is important to update it with the addition of each new subgraph.