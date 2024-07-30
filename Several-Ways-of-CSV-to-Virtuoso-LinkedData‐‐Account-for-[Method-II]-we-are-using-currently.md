## The "Issue" Backgrounding this Article
In order to render RDF data for the LinkedMusic project, we choose CSV(instead of json-ld, RDB etc.), because at current stage(July,2024), CSV's regarded as more adaptive to OpenRefine for data reconciliation with Wikidata.<br>

If asking ChatGPT, "What are different ways to import CSV files with proper URIs into Virtuoso RDF graph database", it may give answer of options like:
> * GPT_A. Virtuoso Conductor
> * GPT_B. Bulk Loader (virtload)
> * GPT_C. RDF Generators (e.g., csv2rdf4lod)
> * GPT_D. Custom Scripts
> * GPT_E. Virtuoso PL Procedures
> * GPT_F. Interactive SQL (ISQL)
> * GPT_G. Sponger

--Then among methods as above, which one is the most appropriate?<br>
Now, we can give a general intro and comparison among the ways of CSV2RDF.<br>
Those listed are just for reference. We can actually summarize as below I, II, III, IV etc.:

## I.CSV into Virtuoso using R2RML
#### --This corresponds to GPT_A, GPT_F
Actually we can import CSV to Virtuoso then into Linked Data--just with a simple click, however, it won't generate custom URIs as desired unless taking some adjustment, as to which, this method transfers to Terminal(mac) and utilizes another RDF language--_RDB to RDF Mapping Language_, abbreviated as R2RML, also as a W3C standard.

The general steps are as below:
### 1.1 Navigation: Conductor>Database>Import>Upload File>Choose File
> Here, one can upload a CSV file(with reconciled URIs as property values)...before clicking “Create Table & Import Data”(as shown below), please designate a Table Qualifier/Owner/Name:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/07b09b81-571a-4833-98f1-dcd187a9bb01)
### 1.2 Check the uploaded data--Navigation:Database/SQL Database Objects
> After CSV Import, one can see:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/a8aa92fc-2c5c-4213-9cd0-5a2eef5f40d6)

### Note
By this step, one may still proceed with Linked Data > Views >Select Qualifier CSV ... as shown in [OpenLink Virtuoso Walkthrough / Tutorial](https://www.youtube.com/watch?v=A8gVp1Wjmso), but only obtaining the converted RDF with default URI as a result. <br>
In order to generate custom RDF, we transfer to the terminal:

### 1.3 Go to terminal(for mac), and access “SQL>” interface by steps as:
> Locate to the bin folder of virtuoso, and refer to [Virtuoso-Setup-Guide](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide) in order to open “ISQL CLI”, where it begins with “SQL>”.
### 1.4 Create a document with a .sql suffix, where the R2RML procedure takes place.
> Please refer to [How to use R2RML?](https://docs.openlinksw.com/virtuoso/r2rmlhow/), where it prepares a basic.sql test file as an example. You don’t need to master SQL language, just adjust the R2RML codes a bit according to the content of your CSV files--still use “CSV2RDF_Sample.DBA.Sample” as an example aforementioned.<br>
By entering `SQL> load basic.sql;`, there pops out the custom RDF triples.<br>
One can also execute 
`SPARQL`
`SELECT * FROM <http://example.com/>`
`WHERE {?s ?p ?o .};`
in the user interface:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/c7c4c53e-08ee-4e28-bc63-368b554de772)

so as to see the custom RDF triples. 
> Attention: as shown above, the Linked Data seems stored in http://example.com/ Named Graph. However, you can not access the Graph in a SPARQL endpoint yet, until you proceed with:
### 1.5 Navigate back to Database > SQL Database Objects > ...
##### --It’s very tricky!
> One should give “Privileges” On Selected Table by clicking the red-framed:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/51b41233-464d-4478-9605-ec2fd8dc7822)

and then:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/374349b2-cc65-4f25-af3f-41bb3e7a3c35)

After granting operational rights to SPARQL, one can finally retrieve the custom Linked Data in 
Linked Data/SPARQL as shown:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/38dc6e60-ec02-4add-978c-57e33a567ba9)

In addition, this method is initially more intended for a Relational Database(RDB) with Schema to RDF with Ontology. In other words: CSV can be regarded as just one of spreadsheets of a RDB. Importing a CSV to Virtuoso's LinkedData is essentially no different from importing a RDB to that of Virtuoso.

**Tips**<br>
An ordinary Virtuoso user may find, via this method, it's impossible to dump the RDF out from Virtuoso.（There might be something to be amended.) Anyway, tips are given: one can dump data in format of CSV from the SPARQL endpoint of Virtuoso--Just by querying with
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

> 2.3 Use a Python script with RDFLib(see csv2rdf_single_subject.py) to generate the turtle data. <br>

We choose turtle just because it’s pleasant for human to read and it’s also concise/contracted. You may also use N-triples, but it’s a little bit redundant.<br>

In addition, turtle is always highlighting the basic structure/logic of triples, similar to SPARQL. Hence turtle is preferred by lots of people; moreover, no one can guarantee we don't ever need to inspect or modify details of RDF data in the furture, so a timely accessibility to a turtle document is always a good facility.

Though, anyway, an RDFLib can dump RDF in all kinds of serialized RDF<bf> 
(by June 10, 2024, we are currently in this way.)<bf>
Accounting for [Method II] we are using: we were a bit incidentally on this way; since [Method I] was a littel “tricky”; it was not until writing this article that [Method I] finally worked.

## III.CSV into Virtuoso using Sponger
#### --This corresponds to GPT_G
As for use of Sponger, please refer to [Virtuoso-Setup-Guide](https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide), where it primarily illustrates the function of Sponger.<br>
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

## IV.Bulk Loader
#### --This corresponds to GPT_B, but is not an independent method with respect to CSV2RDF.
> If you ask ChatGPT "How to use Bulk Loader to convert a CSV to RDF?", it may cause hallucination. ([virtuoso-opensource/issues/1303](https://github.com/openlink/virtuoso-opensource/issues/1303))
Actually, we can either use Bulk Loader to upload lots of CSV files simultaneously or lots of RDF files simultaneously, but not for conversion of CSV2RDF. So this method can be a supplement for GPT_A. Virtuoso Conductor in which each time only one CSV can be uploaded.

### 4.1 Import lots of CSV files simultaneously
Refer to the official tutorial [Virtuoso CSV File Bulk Loader](https://vos.openlinksw.com/owiki/wiki/VOS/VirtCsvFileBulkLoader#CSV%20Bulk%20Loader%20scripts).<br>
#### Tips <br>
1. Before any motion, please run the scripts shown under the headline CSV Bulk Loader scripts.(If it reports errors upon execution, please separate the scripts by the unindented ";")<br>
2. Note the saying of "_Note: Before reloading a CSV file, its entry must be removed from the..._" in the tutorial.
> one can execute the DELETE statement to remove the entry:
```
DELETE FROM "DB.DBA.csv_load_list" WHERE cl_file = 'the entry of cl_file column of the CSV file';
```
> --It’s required that the latter be the single quotes.

### 4.2 Import lots of RDF files simultaneously
Refer to [bulk_loading_RDF_files](https://community.openlinksw.com/t/bulk-loading-rdf-source-files-into-one-or-more-graph-iris/3633).

## V.Virtuoso PL Procedures
#### --This corresponds to GPT_E
Refer to [virtuoso-opensource/issues/1305](https://github.com/openlink/virtuoso-opensource/issues/1305).
> Basically, this method will use a **Virtuoso’s Procedural Language (PL)**, which is a **SQL-based** language used for creating stored procedures, functions, and triggers within the Virtuoso Universal Server. This language allows you to define complex operations and workflows that can be executed on the Virtuoso database.<br>
> It's a virtuoso-specific language.

Yet as you refer to [Virtuoso HowTo: Generating Linked Data from CSV version of Northwind Database](https://community.openlinksw.com/t/virtuoso-howto-generating-linked-data-from-csv-version-of-northwind-database/941), you may find that: <br>
CSV2RDF still relies on SQL, Sponger, R2RML.


## VI.RDF Generators(e.g., csv2rdf4lod)
#### --This correspons to GPT_C
Refer to 
* [digitalbuildings/tools/rdf_generator/](https://google.github.io/digitalbuildings/tools/rdf_generator/)
* [Category:RDF_Generator](https://www.w3.org/2001/sw/wiki/Category:RDF_Generator)
* [https://github.com/klotzbenjamin/rdf-generator](https://github.com/klotzbenjamin/rdf-generator).<br>

It's said csv2rdf4lod involves use of Java.<br>
The last RDF generator still uses RDFLib package + Python + ontology. It may be fundamentally no different from our current [Method II].
What's worth mentioning is, an ontology can be used by an RDFLib package so as to render the mapping of properties and type of entities.


## XXX.Conclusion

The methods above have their respective advantages and defects. <br> Some of the methods are potentially complementary to others(like Bulk Loader to Virtuoso Conductor).Some are possibly not independent(like Virtuoso PL Procedures).<br>

One key point is whether the conversion is done internally or externally. The External methods are like Custom Scripts using python and RDBLib package([Method II]) and RDF Generators(e.g., csv2rdf4lod). Others are basically internal(or Virtuoso-Specific to some extent).<br> 

Above all, we just propose the fore-mentioned first 3 methods(which also permeate/relate the rest of the methods in this article), they have their own unique characteristics and are independent of one another: 

### [Method I] (Internal)
It is a little virtuoso-specific and going through R2RML but is friendly for those who don’t excel at python prgramming. <br>
Probably, with use of ontology, this method would be more automatic.
Till now(July, 2024), this method is worth trying deep.

### [Method II] (External) 
It demands a certain proficiency of python programing but may be universal or flexible in a way. <br>
The mapping procedure is still a bit manual.(Taking the mapping of MusicBrainz for example:[MusicBrainz/mapping.json](https://github.com/DDMAL/linkedmusic-datalake/blob/main/csv2rdf/MusicBrainz/mapping.json))

### [Method III]
It's specially suitable for (see above "incorporating data in a immediate but fragmented manner")...<br>
But you need to customize the URI of entities using SPARQL.
