# RDF Conversion Guidelines

How we model reconciled data as RDF and choose Wikidata properties for it. These are the *concepts and constraints*; for the mechanics of the conversion tool, see the repo pointers below.

*For database-specific documentation, see the `doc/` folder inside each subproject's directory in the [repository](https://github.com/DDMAL/linkedmusic-datalake).*

## What is RDF and why do we use it?

[Resource Description Framework (RDF)](https://en.wikipedia.org/wiki/Resource_Description_Framework) describes metadata through subject–predicate–object triple statements (and sometimes quads, where a fourth item names a graph). Within each statement, the predicate describes a relationship between the subject and a related object.

LinkedMusic uses RDF to build a unified data lake from originally disparate music-related datasets. RDF describes metadata in a compact form and is queryable using SPARQL. See [this overview](https://www.techtarget.com/searchapparchitecture/definition/Resource-Description-Framework-RDF) for more.

## Modeling constraints (the rules we always follow)

- Subjects are **always** URIs from the source database — never Wikidata URIs or strings.
- **No** blank nodes, statements-about-statements, or point-in-time structures.
- **No** qualifiers.
- If a property points to another entity in the dataset, point to *that entity's URI*, never to its QID.
- A "backwards" property direction is fine, as long as the subject is a URI.
- For values that exist in multiple languages, specify the language when possible.
- Always store the **most specific** information available; you can query the rest.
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
- Use the most precise/specific property, unless it is rarely used.
- Respect domain and range.
- For dates/coordinates/etc., use the same data types as Wikidata.

**Rule of thumb: rely on how a property is *used*, not how it is *defined*.** Definitions are often too vague to disambiguate but usage is decisive.

- *Example:* to relate a piece of software to the person who designed it, you might hesitate between `creator (P170)` and `designed by (P287)`. Their definitions don't settle it, but `creator (P170)` is the predicate Wikidata uses between `Linus Torvalds (Q34253)` and `Linux (Q388)`, so use `P170`.
- *Example:* to relate a jazz artist to their work, is the artist a performer or a composer? The relation between Charlie Parker and *Anthropology* is modeled with **both** `composer (P86)` and `performer (P175)` — so use both.

> The repo's [`prop_cli.py`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/prop_cli.py) makes this "look at real usage" workflow fast without leaving your editor. See [`shared/rdf_conversion/rdf_property_mapping_guide.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/rdf_property_mapping_guide.md) for how to use it.

## Step-by-step approach for RDF conversion

### 1. Understand the schema

Reconciled CSV files don't give a good view of the data schema. Before converting, work it out — paying particular attention to:

1. Different types of relationships (many-to-many, one-to-many, one-to-one).
2. **Redundant or duplicated properties** across the files.

### 2. Detect relationship attributes

Some CSV columns describe not a single entity but the *relationship* between two or more entities — these are *relationship attributes*. For example, a track can appear on an album at a specific position, and that position is a relationship attribute. Relationship attributes may need special handling during conversion. (Because we do not use qualifiers or blank nodes, they are typically dropped or attached to one of the entities.)

### 3. Namespaces and URIs

When converting reconciled Q-IDs to URIs:

- **`wd:` (entity prefix) must point to `http://www.wikidata.org/entity/`.
  - Use `wd:Q482994`, not `wd:https://www.wikidata.org/wiki/Q482994`
- **`wdt:` (direct property prefix) must point to `http://www.wikidata.org/prop/direct/`.
  - Use `wdt:P175`, not `wdt:https://www.wikidata.org/wiki/Property:P175`

**Do not mix** HTTP vs. HTTPS or `/entity/` vs. `/wiki/` in these prefixes — inconsistent URIs will not resolve against the Wikidata SPARQL endpoint. See [[List of Prefixes for SPARQL Queries]] for the full set of prefixes loaded in our store.

### 4. Reconcile properties (P-items)

Property reconciliation is the major part of RDF conversion. To keep it consistent:

1. **Compare labels and descriptions**: read the local property's definition, then compare candidate Wikidata properties' definitions.
2. **Verify domain and range**: a valid match should have the local domain/range as a **subset of** or an **exact match** to the Wikidata domain/range.
3. **Object vs. data properties**: check whether both the local and the Wikidata property are object or data properties, and convert accordingly.
   - Object properties point to another entity; data properties store literals (e.g. a person's name).
4. **Select or create**: if no suitable property exists, either add a new property to Wikidata or use an alternative (the latter is not currently done — we use Wikidata properties exclusively; see [Considered but not currently done](#considered-but-not-currently-done)).

A note on `rdfs:label`:

- Some local properties essentially duplicate `rdfs:label` (e.g. "name", "title"). It is usually simpler to map them directly to `rdfs:label` than to a specialized property.
- This also helps the NL→SPARQL system: it expects labels under `rdfs:label` (see [[NLQ2SPARQL Design Rationale]]).

### 5. Exact matches

When an entity itself has been reconciled to Wikidata, use `P2888` (exact match) to link it to its Wikidata item.

### 6. Advanced modeling (why we flatten)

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

Here `ns1:hasRole` modifies the relationship rather than being a direct attribute of the source. Because **we do not use blank nodes or other advanced modeling**, such structures are flattened during conversion (e.g. modeling the role as a standalone property on an intermediate node, or dropping the qualifier).

### 7. Documentation and audit trail

Keep clear documentation of all property-mapping decisions:

1. **Property mappings**: a table mapping local property names to Wikidata P-IDs.
2. **Decision notes**: for each manual or ambiguous reconciliation, record the local value/structure, the candidate matches and rationale, and the final choice.

## Converting with `rdfconv` (the tool)

The repo's [`rdfconv`](https://github.com/DDMAL/linkedmusic-datalake/tree/main/shared/rdfconv) is a config-driven converter: `tomlgen.py` generates a TOML config from a folder of reconciled CSVs, you fill in the property mappings using the guidance above, and `convert.py` emits Turtle. Configs live in [`shared/rdf_config/`](https://github.com/DDMAL/linkedmusic-datalake/tree/main/shared/rdf_config).

The TOML syntax and how to run the converter are documented in the repo (mechanics that stay bound to the tool):

- [`shared/rdf_conversion/rdf_config_syntax.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/rdf_config_syntax.md) — config file syntax and structure.
- [`shared/rdf_conversion/using_rdfconv_script.md`](https://github.com/DDMAL/linkedmusic-datalake/blob/main/shared/rdf_conversion/using_rdfconv_script.md) — prerequisites and how to run a conversion.

## Considered but not currently done

We currently use **Wikidata entities and properties exclusively**. The following were considered and are recorded here so the reasoning isn't lost:

- **Leveraging [Wikidata:WikiProject Music](https://www.wikidata.org/wiki/Wikidata:WikiProject_Music)** as a reference for commonly-used music properties, modeling best practices, and existing mappings.
- **Reconciling against other schemas/ontologies** when Wikidata lacks a suitable class or property. If we ever go beyond Wikidata, the intended priority order (highest to lowest) is:
  1. **Wikidata**
  2. **Music Ontology** (music-specific concepts, e.g. `mo:Record`)
  3. **Schema.org** (widely adopted web metadata)
  4. **Dublin Core** (general-purpose creative works, e.g. `dc:title`, `dc:creator`)

  When several schemas can represent the same concept, choose the one most common in the target ecosystem or the one that best fits our query patterns.
