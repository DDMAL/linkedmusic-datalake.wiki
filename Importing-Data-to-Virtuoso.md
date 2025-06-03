## NOTICE: This page is under construction.

# Using the Bulk Loader

### Overview
This document shows how to:
1. Prepare your host folders and Virtuoso container
2. Whitelist the import paths in `virtuoso.ini`
3. Transfer RDF files (Turtle `.ttl`) from your local machine into two separate subfolders
4. Create per-folder `.graph` files to assign each set of TTLs to its own graph IRI
5. Use `isql` to register and bulk-load each subfolder into Virtuoso
6. Verify that both graphs contain data


We will be following the process outlined in [this guide](https://vos.openlinksw.com/owiki/wiki/VOS/VirtBulkRDFLoader), which describes how to use Virtuoso's bulk loader for data import. Note that it requires the data to already be in one of the following RDF formats:

* `.grdf` –	Geospatial RDF
* `.nq` –	[N-Quads](http://dbpedia.org/resource/N-Quads)
* `.nt` –	[N-Triples](http://dbpedia.org/resource/N-Triples)
* `.owl` –	[OWL](http://dbpedia.org/resource/Web_Ontology_Language)
* `.rdf` –	[RDF/XML](http://dbpedia.org/resource/RDF/XML)
* `.trig` –	[TriG](http://dbpedia.org/resource/TriG_(syntax))
* `.ttl` –	[Turtle](http://dbpedia.org/resource/Turtle_(syntax))
* `.xml` –	[RDF/XML](http://dbpedia.org/resource/RDF/XML)

For this project, we are currently mainly using `.ttl` for its efficiency, readablility, and general ease-of-use.

### 1. Docker Permissions

First, you will need Docker permissions to add to the database. The easiest way is for a `dba` admin user (Liam, Dylan, Hanwen) to add you to the Docker group. They should run this command (Note: this process still needs to be tested (see [#317](https://github.com/DDMAL/linkedmusic-datalake/issues/317)):

`sudo usermod -aG docker <username>`

You can verify your Docker permissions by running `docker ps`. Alternatively, if you have `sudo` permissions, you can prepend `sudo` to your Docker commands to run them (use with extreme caution).

### 2. Create and Organize Host Directories

Next, SSH into the Virtuoso server (see [How to SSH into Staging Virtuoso](https://github.com/DDMAL/linkedmusic-datalake/wiki/How-to-SSH-into-Staging-Virtuoso).

### TODO: Finish documentation (See [#315](https://github.com/DDMAL/linkedmusic-datalake/issues/315))

### 3. Uploading to Virtuoso from Local

Next, you will need to upload your data to the `/srv/webapps/virtuoso/my_virtdb/data/` directory on Virtuoso. In the docker container, this folder is visible at `/database/data`. 

### TODO: Finish documentation (See [#315](https://github.com/DDMAL/linkedmusic-datalake/issues/315))