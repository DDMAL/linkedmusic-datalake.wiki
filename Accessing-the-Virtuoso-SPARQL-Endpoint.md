There are two ways to access the Virtuoso SPARQL endpoint. The first is through the browser at [https://virtuoso.simssa.ca/sparql/](https://virtuoso.simssa.ca/sparql/). Use [https://virtuoso.staging.simssa.ca/sparql/](https://virtuoso.staging.simssa.ca/sparql/) for staging. The second way is through the command line.

## Command Line

1. SSH into Virtuoso ([instructions](https://github.com/DDMAL/linkedmusic-datalake/wiki/How-to-SSH-into-Virtuoso)).

2. Enter the `isql` shell

You will need a Virtuoso account with dba permissions to access the `isql` shell. The credentials here are the same as what you use for Virtuoso Conductor on the web. Contact Liam, Dylan, or Hanwen for access or to make a new account. You will also need to be added to the Docker group. See [this page](https://github.com/DDMAL/linkedmusic-datalake/wiki/Importing-Data-to-Virtuoso#1-ssh-into-virtuoso-and-verify-docker-permissions) for getting Docker permissions. You can verify you have the correct Docker permissions by running `docker ps`.

```bash
docker exec -it my_virtdb isql 1111 <DBA_USERNAME>
```

Then enter your password.

3. Test SPARQL Query

You should now be able to run SPARQL queries! Test with something like the following:

```SPARQL
SPARQL
  SELECT (COUNT(*) AS ?diammCount)
    WHERE { GRAPH <https://linkedmusic.ca/graphs/diamm/> { ?s ?p ?o } };
```