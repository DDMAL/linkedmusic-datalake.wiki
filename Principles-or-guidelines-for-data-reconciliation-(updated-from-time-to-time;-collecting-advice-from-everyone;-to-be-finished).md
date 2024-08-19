### Q and P in WikiData
Don't mix them in using.

### Ask ChatGPT to recommend properties or types for entities

### Check the context where the property is used in Wikidata
> Especially the context of subject->property->object

### In addition to Wikidata, we can reconcile with other metadata schema/ontology such as schema.org.
The recommended list of schema/ontology sorted in descending order based on priority is:
...

### Reconciliation for entities:
All the entities' format should abide by the ones denoted by namespace prefixes `wd` and `wdt`
> `@preifx wd:http://www.wikidata.org/entity/`
> `@preifx wdt:http://www.wikidata.org/prop/direct/`

Be very careful that it's "http" instead of "https"; for `wd`, it's `/entity/` instead of `/wiki/`...<br>
Or the reconciled URI won't be recognized by Wikidata SPARQL Endpoint.

### For those not easy to be mapped to an exact property or type, we prepare two methods as substitute:
#### 1. Add to Wikidata
#### 2. Use the URL of the webpage of the corresponding database
> 2.1 If necessary, we use hash #(document fragment delimiter). Such as <https://musicbrainz.org/doc/Event#Cancelled> in MusicBrainz

> 2.2 If necessary, we can use a fake URL.

### Special situation:
Sometimes we can model with respect to some special situation. Such as
![image](https://github.com/user-attachments/assets/8b4d4d33-d457-41d8-b1e2-0423c0e241ef)
Please refer to https://github.com/DDMAL/linkedmusic-datalake/issues/107