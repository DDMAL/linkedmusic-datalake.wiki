# Current Pipeline for Adding a New Dataset

The standard path is **fetch → reconcile → convert → validate → load into Virtuoso**,
followed by documentation and ontology updates. Larger or more complex sources
need custom methods. RDF-native sources such as the [[CKG feeds|CKG Ingestion]]
still require preprocessing, crosswalks and conversion before loading; musiconn
and Detmold also use OpenRefine for unresolved entities. Follow their pipeline
instead of skipping directly to the loader.

# 1. Retrieve a data dump of the target dataset

Because each new target dataset is unique, retrieving a data dump may not be straightforward. Some datasets will offer data dumps on their website or in an easily accessible place (like GitHub), but others may require the use of a web scraper/crawler. It may be prudent to contact the administrators of the database to see if they are willing to help procure a data dump.

Retain source snapshot dates, licences, checksums and retrieval details. Record
unknown provenance as unknown; a new API response does not replace the historical
snapshot that produced an existing graph. Use the repository's evaluation
manifests and protocol described in [[Preservation and Evaluation]].

# 2. Reformat the data dump as needed

We currently prefer working with data dumps in CSV format, as it is easy to reconcile through OpenRefine. When possible, it is recommended to obtain or convert any new data dumps into CSV.

However, for larger and/or more complex datasets, other file formats may be necessary (such as JSON-LD, TTL, etc). In these instances, custom methods must be used for [Step 3](#3-reconcile-the-data-to-wikidata) (reconciliation) and [Step 4](#4-convert-the-reconciled-data-to-rdf) (RDF conversion). See the [DIAMM](https://github.com/DDMAL/linkedmusic-datalake/tree/main/diamm) and [MusicBrainz](https://github.com/DDMAL/linkedmusic-datalake/tree/main/musicbrainz) documentation for examples of custom methods for reconciliation and conversion to RDF.

# 3. Reconcile the data to Wikidata

We currently use [OpenRefine](https://openrefine.org/) to semi-automatically reconcile items to Wikidata entities (QIDs) for most datasets. OpenRefine also provides the option to export operation histories, allowing users reapply transformations previously done by someone else.

> Note: larger and/or more complex datasets may require custom methods for reconciliation.

Refer to [[Data Reconciliation Guidelines]] for the reconciliation philosophy plus OpenRefine notes, tips, and tricks.

# 4. Convert the reconciled data to RDF

This repository contains [rdfconv](https://github.com/DDMAL/linkedmusic-datalake/tree/main/shared/rdfconv), a set of scripts to help property matching and RDF conversion. 

`tomlgen.py` will automatically generate a TOML file based on a folder of reconciled CSV files. This generated TOML file must then be manually updated with appropriate properties to be used for RDF conversion. Refer to [[RDF Conversion Guidelines]]  for general notes, tips, and tricks on property matching. Note that not every item in the generated TOML will require (or benefit from) a property match.

`convert.py` can then be used to process the original CSV files and, using the associated TOML file, will generate a valid TTL file for importing to Virtuoso.

> Note: larger and/or more complex datasets may require custom methods for RDF conversion.

Refer to [[RDF Conversion Guidelines]] for general notes, tips, and tricks.

# 5. Import the RDF files to Virtuoso

Before loading, run `poetry run python scripts/check_offline.py` from the
repository root and compare a separate candidate conversion with its matching
source/export snapshot. Check identifiers, labels, source relationships, roles,
qualifiers and date precision using independently specified expected answers.
Synthetic tests validate code behavior; they do not establish full-dump fidelity.
Stage changed models, back up the existing graph and record the conversion/schema
revision before production replacement. Follow dataset-specific regeneration
contracts; appending can retain assertions that the repair was meant to remove.

Refer to [[Importing and Updating Data on Virtuoso]] for a step by step guide on importing and updating data on Virtuoso.

# 6. Generate a visual of the new subgraph ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

# 7. Review the visual, perform test SPARQL queries, update as needed

Review the graph visual and property mappings against source definitions,
endpoint types, direction and qualifiers. Reuse existing mappings when their
meanings fit; preserve a source distinction when a broader shared predicate
would erase it. A visual alone cannot establish fidelity or reconciliation
correctness. See [[RDF Conversion Guidelines]].

Once finished, add the new subgraph visual to [[LinkedMusic Ontology Separated by Subgraph]].

# 8. Generate a visual of the full LinkedData ontology

Refer to [[Visualizing the Graph Relationships]] for a step by step guide on how to generate a visual of a graph ontology.

Make sure to chain all subgraph ontologies when using [RDF Grapher](https://www.ldf.fi/service/rdf-grapher) to generate the visual.

Update [[The Full LinkedMusic Data Lake Ontology]] with the new full ontology.

# 9. Update the SESEMMI ontology context

Natural-language querying runs on SESEMMI, which grounds its SPARQL generation on ontology chunks and few-shot examples kept in code (not on the wiki). After adding a new subgraph, update the [SESEMMI repository](https://github.com/DDMAL/SESEMMI):

- Add the new database's ontology chunk to `llm-service/app/graph/schema_corpus.py` — its entity types, their properties, and the graph IRI + entity prefix. Generate the ontology text with the [SPARQL CONSTRUCT used to visualize a graph](https://github.com/DDMAL/linkedmusic-datalake/wiki/Visualizing-the-Graph-Relationships#default-sparql-command).
- Add representative few-shot queries for the new subgraph to `llm-service/app/graph/examples.py`.

See [[NL2SPARQL Overview]] for how these fit together, and [[NLQ2SPARQL Design Rationale]] for the conventions the ontology chunk must follow (e.g. how object placeholders vs. class references are written).

# 10. Add and validate benchmark queries for the new subgraph

Maintain application few-shot examples in SESEMMI's
`llm-service/app/graph/examples.py`, as in Step 9. The datalake's independent
evaluation lives separately in `evaluation/`: define the question, graph scope,
source evidence and expected answers, including unsupported cases. Validate
candidate models in staging before deployment, then record production checks
with the matching deployed revision. Do not require live production queries for
the offline CI suite. Add useful demonstrations to [[Sample LinkedMusic Queries]].

# 11. Update the [[Project Status]] page to reflect the addition of the new dataset

Add the new dataset to the list of [Completed Work](https://github.com/DDMAL/linkedmusic-datalake/wiki/Project-Status#completed-work) and remove it from the [Datasets in-progress](https://github.com/DDMAL/linkedmusic-datalake/wiki/Project-Status#datasets-in-progress) or [Datasets to ingest in the near future](https://github.com/DDMAL/linkedmusic-datalake/wiki/Project-Status#datasets-to-ingest-in-the-near-future) list, as needed.

Each new dataset is listed using the following format:
```markdown
[<name>](<link to source>) - <short description>
- <n> RDF triples
- [visualization](<link to visualization>)
- [documentation](<link to documentation>)
```

Use the [per-graph triple-count query](https://github.com/DDMAL/linkedmusic-datalake/wiki/Accessing-the-Virtuoso-SPARQL-Endpoint#counting-triples-per-graph) to generate a count of the number of triples within each dataset currently in the data lake.

Don't forget to update the total number of triples at the top of the page!

