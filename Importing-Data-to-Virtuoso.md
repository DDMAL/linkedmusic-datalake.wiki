## NOTICE: This page is under construction.

# Using the Bulk Loader

[This page](https://vos.openlinksw.com/owiki/wiki/VOS/VirtBulkRDFLoader) describes how to use Virtuoso's bulk loader for data import. Note that it requires the data to already been in one of the following RDF formats:

* `.grdf` –	Geospatial RDF
* `.nq` –	[N-Quads](http://dbpedia.org/resource/N-Quads)
* `.nt` –	[N-Triples](http://dbpedia.org/resource/N-Triples)
* `.owl` –	[OWL](http://dbpedia.org/resource/Web_Ontology_Language)
* `.rdf` –	[RDF/XML](http://dbpedia.org/resource/RDF/XML)
* `.trig` –	[TriG](http://dbpedia.org/resource/TriG_(syntax))
* `.ttl` –	[Turtle](http://dbpedia.org/resource/Turtle_(syntax))
* `.xml` –	[RDF/XML](http://dbpedia.org/resource/RDF/XML)

### 1. Uploading to Virtuoso from Local

First, you will need to upload your data to the `/srv/webapps/virtuoso/my_virtdb/data/` directory on Virtuoso. In the docker container, this folder is visible at `/database/data`. 

### TODO: Finish documentation (See [#315](https://github.com/DDMAL/linkedmusic-datalake/issues/315))