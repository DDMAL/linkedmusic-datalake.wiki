Welcome to the LinkedMusic Data Lake wiki!

Currently there are 2 main components of the pipeline

1. [Data Processing Pipeline](#pipe)
2. [Virtuoso](#virtuoso)


<a name="pipe"/>

## Data Processing Pipeline

This is the code in 
[DDMAL/linkedmusic-datalake](https://github.com/DDMAL/linkedmusic-datalake). The code to retrieve and convert data from individual databases into JSON-LD format. Currently including SIMSSADB, CantusDB, and TheSession. 


<a name="virtuoso"/>

## Virtuoso

The JSON-LD processed previously is loaded into Virtuoso Quad Store. We can perform SPARQL queries and text search with Virtuoso. See the Virtuoso Wiki page for detailed Virtuoso setup instructions and usage guide.

We have a staging Virtuoso instance running at http://virtuoso.staging.simssa.ca. A McGill VPN is needed. 
