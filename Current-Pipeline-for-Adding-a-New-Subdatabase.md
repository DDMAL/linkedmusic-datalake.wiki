# 1. Retrieve a data dump of the target database

Because each new target database is unique, retrieving a data dump may not be straightforward. Some databases will offer data dumps on their website, or in an easily accessible place, but others may require the use of a web crawler. It may be prudent to contact the administrators of the database to see if they are willing to help procure a data dump.

# 2. Reformat the data dump as needed

We currently default to obtaining data dumps in CSV format, as it is easy to reconcile through OpenRefine. However, for larger and/or more complex datasets, other file formats may be used (such as JSONLD, TTL, etc). In these instances, custom methods must be used for [Step 3](https://github.com/DDMAL/linkedmusic-datalake/wiki/Current-Pipeline-for-Adding-a-New-Subdatabase/_edit#3-reconcile-the-data-to-wikidata) (reconciliation) and [Step 4](https://github.com/DDMAL/linkedmusic-datalake/wiki/Current-Pipeline-for-Adding-a-New-Subdatabase/_edit#4-convert-the-reconciled-data-to-rdf) (RDF conversion).

# 3. Reconcile the data to Wikidata

We currently use [OpenRefine](https://openrefine.org/) to semi-automatically reconcile items to Wikidata entities (QIDs) for most datasets. OpenRefine also has the benefit of allowing users to save and import step histories, which could help save time once a method for reconciling a dataset is defined.

However, larger and/or more complex datasets may require custom methods for reconciliation.

Refer to [[Data Reconciliation Guidelines]] for general notes, tips, and tricks. Refer to [OpenRefine Tips](https://github.com/DDMAL/linkedmusic-datalake/blob/main/doc/openrefine_tips/README.md) for OpenRefine-specific information.

# 4. Convert the reconciled data to RDF

This repository contains [rdfconv](https://github.com/DDMAL/linkedmusic-datalake/tree/main/code/rdfconv), to help property matching and RDF conversion. 

`tomlgen.py` will automatically generating a TOML file based on a folder of reconciled CSV files. This generated TOML file must then be manually updated with appropriate properties to be used for RDF conversion. Refer to [[RDF Conversion Guidelines]]  for general notes, tips, and tricks on property matching. Note that not every item in the generated TOML will require (or benefit from) a property match.

`convert.py` can then be used to process the original CSV files and, using the associated TOML file, will generate a valid TTL file for importing to Virtuoso.

# 5. Import the RDF files to Virtuoso

Refer to [[Importing and Updating Data on Virtuoso]] for a step by step guide on importing and updating data on Virtuoso.

# 6. Generate a visual of the new subgraph ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

# 7. Review the visual, perform test SPARQL queries, update as needed

In order to ensure the ontology makes sense, it is important to carefully review the graph visual and RDF property mappings for consistency and clarity. Because one goal is to standardize the ontology, make sure each new subgraph's ontology follows the mappings laid out by previous subgraph mappings when possible.

Once finished, add the new subgraph visual to [[LinkedMusic Ontology Separated by Subgraph]].

# 8. Generate a visual of the full LinkedData ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

Make sure to chain all subgraph ontologies when using [RDF Grapher](https://www.ldf.fi/service/rdf-grapher) to generate the visual.

Update [[The Full LinkedMusic Data Lake Ontology]] with the new full ontology.

# 9. Update the NLQ2SPARQL context

Because the [[NLQ2SPARQL Context]] contains the full graph ontology, it is important to update it with the addition of each new subgraph.

# 10. Create and validate sample queries relating to the new subgraph

For further testing, it is important to update [[Sample LinkedMusic Queries]] with queries for the newly added subgraph addressing all four challenges.