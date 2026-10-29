# RDF Conversion Guidelines

How we preserve source meanings in RDF and add reviewed Wikidata alignments. These are the *concepts and constraints*; for the mechanics of each converter, see the repository pointers below. Updated 29 October 2026 to reflect the local preservation contracts. Individual converters still have documented fidelity gaps; [[Preservation and Evaluation]] distinguishes implemented code from deployed data.

*For database-specific documentation, see the `doc/` folder inside each subproject's directory in the [repository](https://github.com/DDMAL/linkedmusic-datalake).*

## What is RDF and why do we use it?

[Resource Description Framework (RDF)](https://en.wikipedia.org/wiki/Resource_Description_Framework) describes metadata through subject–predicate–object triple statements (and sometimes quads, where a fourth item names a graph). Within each statement, the predicate describes a relationship between the subject and a related object.

LinkedMusic uses RDF to build a unified data lake from originally disparate music-related datasets. RDF describes metadata in a compact form and is queryable using SPARQL. See [this overview](https://www.techtarget.com/searchapparchitecture/definition/Resource-Description-Framework-RDF) for more.

## Modeling constraints (the rules we always follow)

- Source entities retain their source URIs. Named relationship observations and schema terms may use documented, stable LinkedMusic IRIs.
- Prefer named nodes over anonymous blank nodes when a relationship needs dates, attributes, credit text, or provenance.
- Preserve supplied qualifiers on the relationship they describe. Do not drop them or attach them to an entity merely to flatten the graph.
- Preserve source entity relationships and attach matches to the source nodes. Some reconciled descriptive fields directly contain QIDs; support both documented forms in queries without globally replacing source nodes.
- Define each predicate's direction explicitly. An inverse source representation must still produce the predicate's documented subject/object order.
- For values that exist in multiple languages, specify the language when possible.
- Preserve the **most specific source-supported** information available; broader assertions must not replace it.
  - This is Wikidata's philosophy. A consequence is that there may be no ideal property mapping when you only have less-specific information.
  - E.g. if you have both the city and the venue where a Session took place, store only the venue — you can query the city from the venue. There are clear properties linking a Session to its venue (`P276`) and a venue to its city (`P131`), but no obvious property linking a Session directly to its city.

## Finding candidate properties

- Use `P2888` (exact match) when the entity itself is reconciled (see [Exact matches](#5-exact-matches)).
- Use `rdfs:label` for an entity's name/label and `skos:altLabel` for alternative names.
- Verify a candidate by running a SPARQL query over entities that already have the relation.
- Use Wikidata search to find properties; for large datasets, use the search API.
- An LLM can help reword property names and double-check results.

## Choosing the right property

- Not everything is a Wikidata property.
- Direction matters.
- Use the most precise source-supported property; low usage alone does not justify discarding a distinction.
- Respect domain and range.
- For dates/coordinates/etc., retain source precision and uncertainty with an appropriate datatype and evidence model. Do not invent month/day values for a supplied year or discard interval endpoints to fit a property.

Read authoritative definitions, endpoint types, and direction first; use examples to check the intended interpretation. Examples elsewhere are not evidence that a role exists in the current source record. When a broad Wikidata mapping loses a distinction, retain the source predicate or mint a documented LinkedMusic predicate tied to a stable source type identifier.

- *Example:* a source recording-engineer credit supports that role, not a performer or composer assertion.
- *Example:* a generic CKG related-person link remains role-unspecified, even when other databases describe that person as a composer.

> The repo's [`prop_cli.py`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/prop_cli.py) makes this "look at real usage" workflow fast without leaving your editor. See [`shared/rdf_conversion/rdf_property_mapping_guide.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/rdf_property_mapping_guide.md) for how to use it.

## Step-by-step approach for RDF conversion

### 1. Understand the schema

Reconciled CSV files don't give a good view of the data schema. Before converting, work it out — paying particular attention to:

1. Different types of relationships (many-to-many, one-to-many, one-to-one).
2. **Redundant or duplicated properties** across the files.

### 2. Detect relationship attributes

Some CSV columns describe the *relationship* between entities. A track's position on an album, an engineering credit's dates, and an assistant attribute belong to that relationship. Retain them on a named relationship observation when a direct triple cannot carry them. Preserve partial dates and interval endpoints without inventing precision.

### 3. Namespaces and URIs

When converting reconciled Q-IDs to URIs:

- **`wd:` (entity prefix) must point to `http://www.wikidata.org/entity/`.**
  - Use `wd:Q482994`, not `wd:https://www.wikidata.org/wiki/Q482994`
- **`wdt:` (direct property prefix) must point to `http://www.wikidata.org/prop/direct/`.**
  - Use `wdt:P175`, not `wdt:https://www.wikidata.org/wiki/Property:P175`

**Do not mix** HTTP vs. HTTPS or `/entity/` vs. `/wiki/` in these prefixes — inconsistent URIs will not resolve against the Wikidata SPARQL endpoint. See [[List of Prefixes for SPARQL Queries]] for the full set of prefixes loaded in our store.

Normalize only complete identifiers allowed by the converter's input contract.
Text containing `Q42`, an ambiguous list or an unrelated URL is not a Wikidata
match. In the shared CSV converter, explicit `datatype`/`lang` declarations keep
ID-like names literal and configured prefixes protect local keys. Its existing
missing-value tokens still apply before RDF term conversion. DIAMM and
MusicBrainz auxiliary exports use a narrower bare-QID contract. Consult each
contract before changing an export or regenerating stored RDF.

### 4. Reconcile properties (P-items)

Property reconciliation is the major part of RDF conversion. To keep it consistent:

1. **Compare labels and descriptions**: read the local property's definition, then compare candidate Wikidata properties' definitions.
2. **Verify domain and range**: a valid match should have the local domain/range as a **subset of** or an **exact match** to the Wikidata domain/range.
3. **Object vs. data properties**: check whether both the local and the Wikidata property are object or data properties, and convert accordingly.
   - Object properties point to another entity; data properties store literals (e.g. a person's name).
4. **Select or retain**: reuse a source predicate or an established RDF term only when its meaning and direction fit. Otherwise mint a documented LinkedMusic term tied to the stable source relationship ID. MusicBrainz JSON type IDs are not themselves an official RDF vocabulary.
5. **Add reviewed alignments**: `rdfs:subPropertyOf` is appropriate only when the narrower relation entails the broader relation in the same subject/object direction. Do not declare a specific role equivalent to a generic contributor. Keep base data, schema/alignment graphs, and any materialized broader assertions distinct.

A note on `rdfs:label`:

- Some local properties essentially duplicate `rdfs:label` (e.g. "name", "title"). It is usually simpler to map them directly to `rdfs:label` than to a specialized property.
- This also helps the NL→SPARQL system: it expects labels under `rdfs:label` (see [[NLQ2SPARQL Design Rationale]]).

### 5. Exact matches

When an entity itself has been reconciled to Wikidata, use `P2888` (exact match) to link it to its Wikidata item.

Identifier agreement is not an independent verification of identity. Do not automatically turn P2888 links into `owl:sameAs`, transitive links, or inverse-functional identity rules.

P2888 also links some datasets to non-Wikidata identifiers, such as Cantus Index.
Restrict QID joins to the complete canonical namespace, preserve competing
targets, and keep graph/source-node evidence. See [[Cross-Database Queries]] and
the repository's `evaluation/identifier_review.md` for tested patterns.

### 6. Relationships with additional evidence

Some sources (e.g. RISM) embed detail in blank nodes when extra data needs to hang off a relationship. Example:

```turtle
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix ns1: <https://rism.online/api/v1#> .

<https://rism.online/sources/1000000001>
    a ns1:Source ;
    ns1:hasRelationship [
        dcterms:relation <https://rism.online/people/40005939> ;
        ns1:hasRole <http://id.loc.gov/vocabulary/relators/arr>
    ] .
```

Here `ns1:hasRole` describes the relationship. A direct role predicate can make querying simpler, while a stable named observation retains qualifiers, dates, and provenance. Some existing converters still flatten or omit these details; document that as conversion loss rather than a requirement of this policy. The RISM identifier fix does not remodel all RISM relationships.

### 7. Documentation and audit trail

Keep clear documentation of all property-mapping decisions:

1. **Property mappings**: source type ID/name, retained predicate, definition/source link, endpoint types, direction, and any broader alignment. Include examples of supported and unsupported interpretations.
2. **Decision notes**: for each manual or ambiguous reconciliation, record the local value/structure, the candidate matches and rationale, and the final choice.
3. **Evidence classification**: distinguish source limitations, conversion loss, conversion error, and reconciliation error. Preserve questionable source values; source enrichment and guessed corrections are separate work.
4. **Schema descriptions**: maintain `rdfs:label`, `rdfs:comment`, and source references alongside mappings. Comments do not reconstruct lost roles or activate inference. SESEMMI must explicitly ingest relevant definitions later; loading them into Virtuoso alone does not update application context.
5. **Validation and deployment**: run `poetry run python scripts/check_offline.py` from the repository root, then validate candidate outputs against matching source snapshots before staging. Keep fixture results, historical findings and deployed counts distinct. Follow [[Preservation and Evaluation]] for current status and [[Importing and Updating Data on Virtuoso]] for loading mechanics.

## Converting with `rdfconv` (the tool)

The repo's [`rdfconv`](https://github.com/DDMAL/linkedmusic-datalake/tree/main/shared/rdfconv) is a config-driven converter: `tomlgen.py` generates a TOML config from a folder of reconciled CSVs, you fill in the property mappings using the guidance above, and `convert.py` emits Turtle. Configs live in [`shared/rdf_config/`](https://github.com/DDMAL/linkedmusic-datalake/tree/main/shared/rdf_config).

The TOML syntax and how to run the converter are documented in the repo (mechanics that stay bound to the tool):

- [`shared/rdf_conversion/rdf_config_syntax.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/rdf_config_syntax.md) — config file syntax and structure.
- [`shared/rdf_conversion/using_rdfconv_script.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/using_rdfconv_script.md) — prerequisites and how to run a conversion.

## Source vocabularies and documented local terms

Wikidata provides shared identifiers and useful broader properties, but it is not the only vocabulary used. CKG retains CTO relationship predicates, and the [MusicBrainz contributor pilot](https://github.com/DDMAL/linkedmusic-datalake/blob/main/musicbrainz/doc/relationship_preservation.md) preserves source role types with documented LinkedMusic predicates.

- Consult [Wikidata:WikiProject Music](https://www.wikidata.org/wiki/Wikidata:WikiProject_Music), Music Ontology, Schema.org, and Dublin Core when a precise established term fits.
- Preserve supplied roles and temporal distinctions ahead of vocabulary uniformity. CKG's generic related-person predicate does not establish composition or performance. Archive/catalogue creation, work creation, performance dates, and relationship dates are different facts.
- Use a bounded, independently checked query experiment before enabling inference or materializing broader assertions. No global production reasoning is required by this policy.

When several schemas represent the same concept faithfully, prefer the term best documented and supported by the target query ecosystem.
