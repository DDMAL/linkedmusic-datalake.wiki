We aim to import CSV files into OpenLink Virtuoso, where CSV files can be internally converted into LinkedData/RDF. This approach is beneficial because CSV format facilitates data reconciliation in OpenRefine more easily  than other formats. Is it feasible for CSV2RDF into Virtuoso in a directer way!?
Here are two methods to achieve this:

I.CSV into Virtuoso using R2RML
Actually we can import CSV to virtuoso then into Linked Data, just with a simple click. This method utilizes another RDF language--RDB to RDF Mapping Language, abbreviated as R2RML, also a W3C standard.

The general steps are as below:
1.1Naviagtion: Conductor/Database/Import/upload file/Choose File
> Hereby, one can upload a CSV file(with reconciled URIs as property values)...before clicking “Create Table & Import Data”(as shown below), please designate a Table Qualifier/Owner/Name:
![image](https://github.com/DDMAL/linkedmusic-datalake/assets/63447377/07b09b81-571a-4833-98f1-dcd187a9bb01)
1.2Check the uploaded data--Navigation:Database/SQL Database Objects
> After CSV Import, one can see:

1.3Go to terminal(for mac), and to the “SQL>” interface by steps as:
> Locate to the bin folder of virtuoso, and refer to https://github.com/DDMAL/linkedmusic-datalake/wiki/Virtuoso-Setup-Guide in order to open “ISQL CLI”, where it begins with “SQL>”.
1.4Make a document with suffix .sql, where the R2RML procedure takes place.
> Please refer to https://docs.openlinksw.com/virtuoso/r2rmlhow/, where it prepares a basic.sql test file as an example. You don’t have to master SQL language, just need to adjust the R2RML codes a bit according to the content of your CSV files--let’s say “CSV2RDF_Sample.DBA.Sample” as mentioned before.
By entering SQL> load basic.sql;, there pops out the custom RDF triples.
One can also execute 
SPARQL
SELECT * FROM <http://example.com/>
WHERE {?s ?p ?o .};
in the user interface:
so as to see the custom RDF triples. 
> Attention: as shown above, the Linked Data seems stored in http://example.com/ Named Graph. However you can not access the Graph in a SPARQL endpoint yet until you go on with:
1.5Navigate back to Database/External Data Sources/...
It’s very tricky!
> One should give “Privileges” On Selected Table by clicking the red-framed:

and then:

After granting operational rights to SPARQL, one can finally retrieve the custom Linked Data in 
Linked Data/SPARQL as shown:


In addition, this method is inately more intended for a Relational Database(RDB) with Schema to RDF with Ontology. To put it another way: CSV can be regarded as just one of spreadsheets of a RDB.


II.CSV to Turtle(a serialized RDF) before Uploading to Virtuoso
This method distinctively replies on a package for Python called “RDFLib”(Lib is short for Library) as shown: https://rdflib.readthedocs.io/en/stable/.
With this package as well as a decent python programing skill, one can convert a CSV to any RDF format.

We choose turtle just because it’s pleasant for human to read and it’s also concise/contracted. You may also use N-triples, but it’s a little bit redundant.
In addition, turtle is always highlighting the basic structure/logic of triples so it is with SPARQL. Hence turtle is preferred by lots of people; moreover, no one can guarantee we don't ever need to inspect or modify details of RDF data in the furture, so a timely accessibility to Turtle is always a good facility.

Though, anyway, a RDFLib can dump RDF in all kinds of serialized RDF 
(by June 10, 2024, we are currently in this way.)
Accounting for the 2nd way we are in: we were a bit incidentally on this way; since [Method I] was a littel “tricky”; it was not until writing this article that [Method I] finally worked.

III.Conclusion
The 2 ways have their respective advantages and defects. [Method I] is a little virtuoso-specific and going through R2RML but is friendly for those who don’t excel at python prgramming. On ther contrary, [Method II] demands a certain proficiency of python programing but may be universal or flexible in a way. 