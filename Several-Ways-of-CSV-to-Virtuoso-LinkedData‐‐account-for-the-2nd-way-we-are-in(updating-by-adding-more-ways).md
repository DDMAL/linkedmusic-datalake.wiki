## The "Issue" backgrounding This Article
In order to render RDF data for the LinkedMusic project, we choose CSV(instead of json-ld, RDB etc.), because at current stage(July,2024), CSV's regarded more adaptive to OpenRefine for data reconciliation with Wikidata.<br>

So, if asking ChatGPT, "What are different ways to import CSV files with proper URIs into Virtuoso RDF graph database", it may give answer of options like:
> * GPT_A. Virtuoso Conductor
> * GPT_B. Bulk Loader (virtload)
> * GPT_C. RDF Generators (e.g., csv2rdf4lod)
> * GPT_D. Custom Scripts
> * GPT_E. Virtuoso PL Procedures
> * GPT_F. Interactive SQL (ISQL)
> * GPT_G. Sponger

--Then among those methods as above, which one is the most appropriate?<br>
Now, we can give a general intro and comparison among the ways of CSV2RDF.<br>
Those listed are just for reference. We can actually summarize as below:

## I.CSV into Virtuoso using R2RML
#### --This corresponds to GPT_A, GPT_F
Actually we can import CSV to Virtuoso then into Linked Data--just with a simple click, but it won't generate custom URIs as desired unless taking some adjustment. As to adjustment, this method utilizes another RDF language--RDB to RDF Mapping Language, abbreviated as R2RML, also a W3C standard.

The general steps are as below:
### 1.1 Navigation: Conductor/Database/Import/upload file/Choose File
> Hereby, one can upload a CSV file(with reconciled URIs as property values)...before clicking “Create Table & Import Data”(as shown below), please designate a Table Qualifier/Owner/Name:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/07b09b81-571a-4833-98f1-dcd187a9bb01)
### 1.2 Check the uploaded data--Navigation:Database/SQL Database Objects
> After CSV Import, one can see:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/a8aa92fc-2c5c-4213-9cd0-5a2eef5f40d6)

### 1.3 Go to terminal(for mac), and to the “SQL>” interface by steps as:
> Locate to the bin folder of virtuoso, and refer to [Virtuoso-Setup-Guide](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide) in order to open “ISQL CLI”, where it begins with “SQL>”.
### 1.4 Make a document with suffix .sql, where the R2RML procedure takes place.
> Please refer to [How to use R2RML?](https://docs.openlinksw.com/virtuoso/r2rmlhow/), where it prepares a basic.sql test file as an example. You don’t have to master SQL language, just need to adjust the R2RML codes a bit according to the content of your CSV files--still use “CSV2RDF_Sample.DBA.Sample” as an example aforementioned.<br>
By entering `SQL> load basic.sql;`, there pops out the custom RDF triples.<br>
One can also execute 
`SPARQL`
`SELECT * FROM <http://example.com/>`
`WHERE {?s ?p ?o .};`
in the user interface:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/c7c4c53e-08ee-4e28-bc63-368b554de772)

so as to see the custom RDF triples. 
> Attention: as shown above, the Linked Data seems stored in http://example.com/ Named Graph. However you can not access the Graph in a SPARQL endpoint yet until you go on with:
### 1.5 Navigate back to Database/External Data Sources/...
##### --It’s very tricky!
> One should give “Privileges” On Selected Table by clicking the red-framed:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/51b41233-464d-4478-9605-ec2fd8dc7822)

and then:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/374349b2-cc65-4f25-af3f-41bb3e7a3c35)

After granting operational rights to SPARQL, one can finally retrieve the custom Linked Data in 
Linked Data/SPARQL as shown:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/38dc6e60-ec02-4add-978c-57e33a567ba9)

In addition, this method is initially more intended for a Relational Database(RDB) with Schema to RDF with Ontology. To put it another way: CSV can be regarded as just one of spreadsheets of a RDB. Importing a CSV to Virtuoso's LinkedData is essentially no different from importing a RDB to that of Virtuoso.

**Tips**<br>
An ordinary Virtuoso user may find, via this method, it's impossible to dump the RDF out from Virtuoso.（There might be something to be amended.) Anyway, tips are given: one can dump data in format of CSV from the SPARQL endpoint of Virtuoso--Just by query with
```
select distinct * where {?s ?p ?o}
```
One can do just a little integration on the CSV to make it formatted in N-triples.(That also accounts why we prefer to use turtle which is a  kind of N-triples.)

## II.CSV to Turtle(a serialized RDF) before Uploading to Virtuoso
#### --This corresponds to GPT_D. Custom Scripts
This method distinctively replies on a package for Python called “RDFLib”(Lib is short for Library) as shown: [RDBLib](https://rdflib.readthedocs.io/en/stable/).<br>
With this package as well as a decent python programing skill, one can convert a CSV to any RDF format.<br>
Taking a conversion for MusicBrainz into RDF for example(merge corresponding CSVs of different Entities into one RDF, see [csv2rdf](https://github.com/DDMAL/linkedmusic-datalake/tree/main/csv2rdf)):<br>
The general coding procedures are:<br>

> 2.1 Every CSV represents an entity in a RDB. The first column is the instance, the other columns are the values of properties. <br>

> 2.2 Use a Python script(see get_relations.py) to generate a mapping.json, then fill in the mapped URI for the entities and properties. <br>

> 2.3 use a Python script with RDFLib(see csv2rdf_single_subject.py) to generate the turtle data. <br>

We choose turtle just because it’s pleasant for human to read and it’s also concise/contracted. You may also use N-triples, but it’s a little bit redundant.<br>

In addition, turtle is always highlighting the basic structure/logic of triples so it is with SPARQL. Hence turtle is preferred by lots of people; moreover, no one can guarantee we don't ever need to inspect or modify details of RDF data in the furture, so a timely accessibility to a turtle document is always a good facility.

Though, anyway, a RDFLib can dump RDF in all kinds of serialized RDF<bf> 
(by June 10, 2024, we are currently in this way.)<bf>
Accounting for the 2nd way we are in: we were a bit incidentally on this way; since [Method I] was a littel “tricky”; it was not until writing this article that [Method I] finally worked.

## III.CSV into Virtuoso using Sponger(updating since Jun 20)
#### -This corresponds to GPT_G
As for use of Sponger, Please refer to [Virtuoso-Setup-Guide](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide), where it primarily illustrates the function of Sponger.<br>
### 3.1 Locate the CSV File
Ensure that a CSV file be accessible via a URL, directly! Such as rendering it from GitHub's "Raw" display of a CSV file: https://raw.githubusercontent.com/...
### 3.2 Prepare the Sponging Request
On SPARQL interface, input:
```
DEFINE get:soft "soft"
DEFINE input:grab-all "yes"
DEFINE input:grab-limit 1
LOAD <https://raw.githubusercontent.com/an/example/path/to/yourfile.csv> INTO GRAPH <http://your-virtuoso-instance/graph/for/csv/data>
```
### 3.3 Inspection with SPARQL
When the query above is executed, the Sponger will retrieve the CSV file and process it. The Sponger uses a built-in CSV parser to convert the file into RDF triples. It will automatically generate a URI for each row and map columns to properties based on the headers.<br>

At the same time, it will generate lots of metadata(you can ignore it.) in form of triples in the `GRAPH <http://your-virtuoso-instance/graph/for/csv/data>`.<br>

One can review the data by SPARQL but will find the URI not in a custom way.<br>

According to suggestions of ChatGPT, just use SPARQL to modify the URI as you will.<br> 

### **In my opinion, this method might be suitable for incorporating data in a immediate but fragmented manner.**

## IV.Bulk Loader(being experimented(Jun 24, 2024))
### 4.1 Prepare the CSV file in a path that can be accessed by Virtuoso
For example, the snippets are(1 header and 3 rows of entries):<br>
```
Chant_ID,incipit,genre,src_link
562633,Ecce nunc palam loqueris et,http://www.wikidata.org/entity/Q582093,https://cantusdatabase.org/source/123756
671551,Dominus tamquam ovis ad victimam,http://www.wikidata.org/entity/Q582093,https://cantusdatabase.org/source/669163
562160,Seniores populi consilium fecerunt ut,http://www.wikidata.org/entity/Q604748,https://cantusdatabase.org/source/123756
...
```
### 4.2 Prepare a text file with suffix .ld
The content in the file:<br>
* [version 1 by GPT4.0]
```
ld_dir ('.', 'sampleData.csv', 'http://example.com/mygraph/UseBulkLoaderForCSV');
DB.DBA.CSV2RDF_LOAD();
rdf_loader_run();
checkpoint;
```
--Presumed that the CSV file has the name "sampleData" and put in a "my_virdb" folder(the directory where the Virtuoso server process was started) and '.' means the sampleData.csv is put in the same directory.<br>
But the scripts above lack something that is the mappings.<br>
--It hasn't worked out! Please see version 2:
* [version 2 by GPT4.0]
```
ld_dir ('.', 'sampleData.csv', 'http://example.com/mygraph/UseBulkLoaderForCSV');
DB.DBA.TTLP_MT (file_to_string_output ('./mappings.ttl'), '', 'http://example.com/mygraph/UseBulkLoaderForCSV', 2);
rdf_loader_run();
checkpoint;
```
--This considers the mapping from CSV to URI(please see as below); but hasn't worked out yet, either.
### 4.3 Define mappings.ttl that appeared in version 2
The content in the file, eg:
```
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix chant: <http://example.com/ontology/chant/> .
@prefix data: <http://example.com/data/> .

<http://example.com/mygraph/UseBulkLoaderForCSV> a rdfs:Graph ;
    rdfs:label "Chant data graph" .

chant:Chant_ID a rdfs:Property ;
    rdfs:label "Chant ID" ;
    rdfs:range xsd:string .

chant:incipit a rdfs:Property ;
    rdfs:label "Incipit" ;
    rdfs:range xsd:string .

chant:genre a rdfs:Property ;
    rdfs:label "Genre" ;
    rdfs:range xsd:URL .

chant:src_link a rdfs:Property ;
    rdfs:label "Source Link" ;
    rdfs:range xsd:URL .
```
--Place the mappings.ttl file in the same directory as your sampleData.csv.
### 4.4 Execute the scripts from terminal
`isql -U dba -P mysecret -S 1111 /path/to/my_virtdb/LoaderScript.ld`
### 4.5 Check
#### 4.5.1 ISQL
`select * from "DB.DBA.LOAD_LIST";`
#### 4.5.2 SPARQL
`SPARQL SELECT * FROM <http://example.com/mygraph/UseBulkLoaderForCSV> WHERE { ?s ?p ?o } LIMIT 10;`
## XXX.Conclusion and Outlook
The ways above have their respective advantages and defects. <br>

### [Method I]
It is a little virtuoso-specific and going through R2RML but is friendly for those who don’t excel at python prgramming. <br>

### [Method II] 
It demands a certain proficiency of python programing but may be universal or flexible in a way. 

### [Method III]
It's specially suitable for (see above "incorporating data in a immediate but fragmented manner")...

### * These methods essentially haven't got away from the ontologies.(to be finished)