*For database-specific documentation, see the [documentation folder](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc) in the repo.*

# General guidelines #

- Subjects are *always* URIs from the database, never WD URIs or strings
- No blank nodes/statements/point-in-time structures
- No qualifiers
- If a property points to another entity in the dataset, always point to it, never to the QID
- If a property is backwards, that's fine so long as the subject is a URI
- For data that has multiple values in multiple languages, specify the language when possible

# Methods to find properties #

- Use P2888 (exact match) when the entity itself is reconciled
- Use rdfs:label for entity name/label
- Use SPARQL query on to entities that have that relation to verify
- An LLM can help to double-check results
- Use WD search to search properties
- for large datasets, use the search API
	- LLMs can be useful for rewording property names

# Determining which property to use #

- Not everything is a WD property
- Direction matters!
- Use the most precise/specific property unless it is rarely used
- Respect domain/range
- For dates/coordinates/etc, use the same data types as WD

## 1. Overview of Schema Considerations

When reconciling data from CSV files, we lack a unified view of the underlying schema. This makes it essential to:

1. **Identify relationship-specific attributes** that link multiple entities.
2. **Detect redundant or duplicated properties** across different CSV exports.

These steps help ensure consistent modeling and avoid mismatches when mapping to external ontologies like Wikidata.

## 2. Detecting Relationship Attributes in CSVs

Some columns in a CSV file do not describe a single entity in isolation, but rather the link between two or more entities. These are *relationship-specific attributes*.

### 2.1 Why It Matters

* **Entities vs. Relationships**: Entity attributes belong solely to one entity (e.g., a person's birth date). Relationship attributes describe a connection (e.g., the track number of a tune on a recording).
* **Impact on Reconciliation**: Mistaking a relationship attribute for an entity property can lead to incorrect mappings and loss of important links.

### 2.2 Example: Recording ↔ Tune

| recording_id | track | number | tune |
|-------------|-------|--------|------|
| https://thesession.org/recordings/626 | 1 | 1 | Beidh Aonach Amarach |
| https://thesession.org/recordings/626 | 1 | 2 | Bean An Ti Ar Lar |
| https://thesession.org/recordings/4 | 1 | 1 | Johnny Boyle's |

* **`track`** and **`number`** depend on both a **recording** and a **tune**.
* These columns should be modeled as attributes of the *Recording–Tune* relationship, not of the Recording entity alone.

### 2.3 How to Handle

1. **Identify candidate columns**: Look for columns whose values repeat or vary only when combined with other entity identifiers.
2. **Annotate relationship fields**: Maintain a separate mapping or metadata note indicating that these columns belong to a relationship table or junction entity.
3. **Design reconciliation rules**: When matching to Wikidata or another ontology, create a distinct intermediate node for the relationship and attach these properties there.

## 3. Detecting Redundant Properties Across CSV Files

Multiple CSV downloads or exports from the same source can sometimes contain overlapping properties. For example, two spreadsheets might each include a "label_name" column for releases.

### 3.1 Why It Matters

* **Inconsistent Values**: One file's "label_name" might be slightly different from another file's due to typos or formatting, leading to mismatches.
* **Duplicate Effort**: Reconciling the same property twice wastes time and may introduce subtle differences in mappings.

### 3.2 How to Handle

1. **Compare column names and data types** across all CSV files for a given entity or dataset.
2. **Consolidate overlapping columns**: Choose one canonical column to represent a property (e.g., "release_label"), and ignore or merge others.
3. **Record exceptions**: If two columns are semantically distinct (e.g., "label_name" vs. "label_organization"), keep both but clarify their difference in a metadata note.

## 4. Reconciling with Wikidata (Q and P Prefixes)

When mapping local entities and properties to Wikidata, follow these guidelines:

### 4.1 Namespace Best Practices

* **`wd:` (Entity prefix)** must point to `http://www.wikidata.org/entity/`.
  * ✅ `wd:Q482994`
  * ❌ `wd:https://www.wikidata.org/wiki/Q482994`

* **`wdt:` (Direct property prefix)** must point to `http://www.wikidata.org/prop/direct/`.
  * ✅ `wdt:P175`
  * ❌ `wdt:https://www.wikidata.org/wiki/Property:P175`

**Do not mix** HTTP vs. HTTPS or `/entity/` vs. `/wiki/` in these prefixes. Inconsistent URIs will not resolve in the Wikidata SPARQL endpoint.

### 4.2 Handling Ambiguous Entity Types

* **Example**: In TheSession, "recording" refers to an album, which is `wd:Q482994`. In Wikidata, "recorded music" is `wd:Q49017950`.
* **MusicBrainz** has both "recorded music" and "album" as separate concepts. Choose the Wikidata class that best matches your local meaning.

## 5. Reconciling Entities (Q Items)

### 5.1 Determine Entity Class/Type

1. **Identify each entity's class** using SPARQL on interim RDF:

   ```sparql
   # Check the entity's type
   ?entity wdt:P31 ?wikidataClass .
   ```

2. **Map local "type" columns** (if present) to appropriate Wikidata subclasses or instances.
   * If a CSV header lists "type" (e.g., "SeriesType"), treat it as a subtype of the main entity.
   * Rename ambiguous header names (e.g., "type" in MusicBrainz Series) to `typeOfContainedEntity` to avoid confusion with RDF's `rdf:type`.

### 5.2 Choose Preferred Wikidata Item

For the initial data ingestion phase, do **NOT** spend more than ~1 minute on any single item. If the correct entity is not immediately apparent, leave the entry as a string literal, but document the item. You should have a running document of unclear entities. These will be investigated more thoroughly at a later stage. If you end up making a judgement call, you should record this as well. It may be useful to keep in mind that when multiple candidates match, the Q-ID that's more widely used and more stable tends to be correct. This is often the smaller Q-ID.

### 5.3 Record Keeping

* Create a reconciliation sheet with columns: `local_id`, `local_label`, `chosen_QID`, `reason_for_choice`.
* For controlled vocabularies (e.g., MusicBrainz label types like "Bootleg Production," "Original Production," etc.), record each term's mapping explicitly.

## 6. Reconciling Properties (P Items)

### 6.1 Manual Matching for Properties

1. **Compare labels and descriptions**: Read the local property's definition, then find candidate Wikidata properties.
2. **Verify domain and range**: Check `rdfs:domain` and `rdfs:range` on both your local property and the Wikidata candidate.
   * A valid match should have local domain/range **subset** of the Wikidata domain/range.
3. **Select or create**: If no suitable property exists, decide whether to:
   * Add a new property to Wikidata, or
   * Use an alternative (e.g., Schema.org, see Section 7).

### 6.2 Reconciling Property Values

* **Automate with OpenRefine**: For many properties (e.g., "artist_name" → `wdt:P175`), OpenRefine can batch-match text values to Q-IDs.
* **Data vs. Object Properties**:
  * **Object Property**: Points to another Wikidata item (e.g., performer → `wdt:P175`).
  * **Data Property**: Stores literals (e.g., date of release → `wdt:P577`).
* **Be mindful of databases that use names as data properties** (e.g., TheSession often stores performer names as plain text under `P175`). This can introduce ambiguity.

### 6.3 Using `rdfs:label`

* Some local properties essentially duplicate `rdfs:label` (e.g., "name," "title"). It is often simpler to map them directly to `rdfs:label` instead of a specialized property.
* Benefit: LLM-driven SPARQL generation (LLM2SPARQL) often expects labels to be under `rdfs:label`.

## 7. Leveraging Wikidata:WikiProject Music

Consult the [Wikidata:WikiProject Music](https://www.wikidata.org/wiki/Wikidata:WikiProject_Music) page for:

1. **Commonly used properties** in the music domain (e.g., recording, performer, label).
2. **Best practices** for modeling music-related data.
3. **Examples of existing mappings** that can serve as templates.

## 8. Reconciling with Other Schemas and Ontologies

When Wikidata lacks a suitable class or property, consider:

1. **Schema.org**: Widely adopted for web metadata.
2. **Music Ontology** (Music Ont.): Focused on music-specific concepts (e.g., `mo:Record`).
3. **Dublin Core**: General-purpose for creative works (`dc:title`, `dc:creator`).

**Priority Order** (highest to lowest):

1. **Wikidata**
2. **Music Ontology**
3. **Schema.org**
4. **Dublin Core**

> If multiple schemas can represent the same concept, choose the one most common in your target ecosystem, or the one that best aligns with your query patterns.

## 9. Special Situations and Advanced Modeling

### 9.1 Nested or Blank Node Structures

Some sources (e.g., RISM) embed details in blank nodes. Example:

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

* **`ns1:hasRole`** is not a direct attribute of the source but modifies the relationship.
* **Decision point**: Model `ns1:hasRole` as:
  1. A standalone property on an intermediate node, or
  2. A nested structure that remains within the blank node.

Record your choice and document reasoning in your database's [documentation folder](https://github.com/DDMAL/linkedmusic-datalake/tree/main/doc).

### 9.2 Exact Matches and `owl:sameAs`

To ensure full connectivity and reasoning in Virtuoso, insert both:

* **`wdt:P2888`** (exact match URL), and
* **`owl:sameAs`** (OWL equivalence).

**Example SPARQL Insert**:

```turtle
INSERT {
  GRAPH <urn:reason.example> {
    <http://InstanceA_local> <http://property> <http://InstanceB_local> .
    <http://InstanceA_local> owl:sameAs <http://InstanceA_wiki> .
    <http://InstanceB_local> owl:sameAs <http://InstanceB_wiki> .
  }
}
```

* When querying with reasoning (`DEFINE input:same-as "yes"`), you will retrieve inferred triples from both direct and `owl:sameAs` relationships.
* See [Issue #100](https://github.com/DDMAL/linkedmusic-datalake/issues/100) for details.

## 10. Documentation and Audit Trail

Maintain clear documentation for all reconciliation decisions:

1. **Entity mappings**: A spreadsheet linking local IDs and labels to Wikidata Q-IDs (and any other schemas).
2. **Property mappings**: A table mapping local property names to Wikidata P-IDs, Schema.org terms, or Music Ontology classes.
3. **Decision notes**: For each manual or ambiguous reconciliation, record:
   * The local value or structure.
   * Candidate matches and rationale.
   * Final choice and any special modeling steps (e.g., blank nodes, nested properties).