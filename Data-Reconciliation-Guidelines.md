<html><head></head><body><h2>0. Overview of Schema Considerations</h2>
<p>When reconciling data from CSV files, we lack a unified view of the underlying schema. This makes it essential to:</p>
<ol>
<li>
<p><strong>Identify relationship-specific attributes</strong> that link multiple entities.</p>
</li>
<li>
<p><strong>Detect redundant or duplicated properties</strong> across different CSV exports.</p>
</li>
</ol>
<p>These steps help ensure consistent modeling and avoid mismatches when mapping to external ontologies like Wikidata.</p>
<hr>
<h2>1. Detecting Relationship Attributes in CSVs</h2>
<p>Some columns in a CSV file do not describe a single entity in isolation, but rather the link between two or more entities. These are <em>relationship-specific attributes</em>.</p>
<h3>1.1 Why It Matters</h3>
<ul>
<li>
<p><strong>Entities vs. Relationships</strong>: Entity attributes belong solely to one entity (e.g., a person’s birth date). Relationship attributes describe a connection (e.g., the track number of a tune on a recording).</p>
</li>
<li>
<p><strong>Impact on Reconciliation</strong>: Mistaking a relationship attribute for an entity property can lead to incorrect mappings and loss of important links.</p>
</li>
</ul>
<h3>1.2 Example: Recording ↔ Tune</h3>

recording_id | track | number | tune
-- | -- | -- | --
https://thesession.org/recordings/626 | 1 | 1 | Beidh Aonach Amarach
https://thesession.org/recordings/626 | 1 | 2 | Bean An Ti Ar Lar
https://thesession.org/recordings/4 | 1 | 1 | Johnny Boyle’s


<ul>
<li>
<p><strong><code inline="">track</code></strong> and <strong><code inline="">number</code></strong> depend on both a <strong>recording</strong> and a <strong>tune</strong>.</p>
</li>
<li>
<p>These columns should be modeled as attributes of the <em>Recording–Tune</em> relationship, not of the Recording entity alone.</p>
</li>
</ul>
<h3>1.3 How to Handle</h3>
<ol>
<li>
<p><strong>Identify candidate columns</strong>: Look for columns whose values repeat or vary only when combined with other entity identifiers.</p>
</li>
<li>
<p><strong>Annotate relationship fields</strong>: Maintain a separate mapping or metadata note indicating that these columns belong to a relationship table or junction entity.</p>
</li>
<li>
<p><strong>Design reconciliation rules</strong>: When matching to Wikidata or another ontology, create a distinct intermediate node for the relationship and attach these properties there.</p>
</li>
</ol>
<hr>
<h2>2. Detecting Redundant Properties Across CSV Files</h2>
<p>Multiple CSV downloads or exports from the same source can sometimes contain overlapping properties. For example, two spreadsheets might each include a “label_name” column for releases.</p>
<h3>2.1 Why It Matters</h3>
<ul>
<li>
<p><strong>Inconsistent Values</strong>: One file’s “label_name” might be slightly different from another file’s due to typos or formatting, leading to mismatches.</p>
</li>
<li>
<p><strong>Duplicate Effort</strong>: Reconciling the same property twice wastes time and may introduce subtle differences in mappings.</p>
</li>
</ul>
<h3>2.2 How to Handle</h3>
<ol>
<li>
<p><strong>Compare column names and data types</strong> across all CSV files for a given entity or dataset.</p>
</li>
<li>
<p><strong>Consolidate overlapping columns</strong>: Choose one canonical column to represent a property (e.g., “release_label”), and ignore or merge others.</p>
</li>
<li>
<p><strong>Record exceptions</strong>: If two columns are semantically distinct (e.g., “label_name” vs. “label_organization”), keep both but clarify their difference in a metadata note.</p>
</li>
</ol>
<hr>
<h2>3. Reconciling with Wikidata (Q and P Prefixes)</h2>
<p>When mapping local entities and properties to Wikidata, follow these guidelines:</p>
<h3>3.1 Namespace Best Practices</h3>
<ul>
<li>
<p><strong><code inline="">wd:</code> (Entity prefix)</strong> must point to <code inline="">http://www.wikidata.org/entity/</code>.</p>
<ul>
<li>
<p>✅ <code inline="">wd:Q482994</code></p>
</li>
<li>
<p>❌ <code inline="">wd:https://www.wikidata.org/wiki/Q482994</code></p>
</li>
</ul>
</li>
<li>
<p><strong><code inline="">wdt:</code> (Direct property prefix)</strong> must point to <code inline="">http://www.wikidata.org/prop/direct/</code>.</p>
<ul>
<li>
<p>✅ <code inline="">wdt:P175</code></p>
</li>
<li>
<p>❌ <code inline="">wdt:https://www.wikidata.org/wiki/Property:P175</code></p>
</li>
</ul>
</li>
</ul>
<p><strong>Do not mix</strong> HTTP vs. HTTPS or <code inline="">/entity/</code> vs. <code inline="">/wiki/</code> in these prefixes. Inconsistent URIs will not resolve in the Wikidata SPARQL endpoint.</p>
<h3>3.2 Handling Ambiguous Entity Types</h3>
<ul>
<li>
<p><strong>Example</strong>: In TheSession, “recording” refers to an album, which is <code inline="">wd:Q482994</code>. In Wikidata, “recorded music” is <code inline="">wd:Q49017950</code>.</p>
</li>
<li>
<p><strong>MusicBrainz</strong> has both “recorded music” and “album” as separate concepts. Choose the Wikidata class that best matches your local meaning.</p>
</li>
</ul>
<hr>
<h2>4. Reconciling Entities (Q Items)</h2>
<h3>4.1 Determine Entity Class/Type</h3>
<ol>
<li>
<p><strong>Identify each entity’s class</strong> using SPARQL on interim RDF:</p>
<pre><code class="language-sparql"># Check the entity’s type
?entity wdt:P31 ?wikidataClass .
</code></pre>
</li>
<li>
<p><strong>Map local “type” columns</strong> (if present) to appropriate Wikidata subclasses or instances.</p>
<ul>
<li>
<p>If a CSV header lists “type” (e.g., “SeriesType”), treat it as a subtype of the main entity.</p>
</li>
<li>
<p>Rename ambiguous header names (e.g., “type” in MusicBrainz Series) to <code inline="">typeOfContainedEntity</code> to avoid confusion with RDF’s <code inline="">rdf:type</code>.</p>
</li>
</ul>
</li>
</ol>
<h3>4.2 Choose Preferred Wikidata Item</h3>
<ul>
<li>
<p><strong>When multiple candidates match</strong>: Pick the one with the smaller Q-ID. Lower IDs tend to be more widely used and stable.</p>
</li>
<li>
<p><strong>Log manual mappings</strong>: Maintain a spreadsheet of local IDs → Wikidata Q-IDs, especially for items reconciled manually.</p>
</li>
</ul>
<h3>4.3 Record Keeping</h3>
<ul>
<li>
<p>Create a reconciliation sheet with columns: <code inline="">local_id</code>, <code inline="">local_label</code>, <code inline="">chosen_QID</code>, <code inline="">reason_for_choice</code>.</p>
</li>
<li>
<p>For controlled vocabularies (e.g., MusicBrainz label types like “Bootleg Production,” “Original Production,” etc.), record each term’s mapping explicitly.</p>
</li>
</ul>
<hr>
<h2>5. Reconciling Properties (P Items)</h2>
<h3>5.1 Manual Matching for Properties</h3>
<ol>
<li>
<p><strong>Compare labels and descriptions</strong>: Read the local property’s definition, then find candidate Wikidata properties.</p>
</li>
<li>
<p><strong>Verify domain and range</strong>: Check <code inline="">rdfs:domain</code> and <code inline="">rdfs:range</code> on both your local property and the Wikidata candidate.</p>
<ul>
<li>
<p>A valid match should have local domain/range <strong>subset</strong> of the Wikidata domain/range.</p>
</li>
</ul>
</li>
<li>
<p><strong>Select or create</strong>: If no suitable property exists, decide whether to:</p>
<ul>
<li>
<p>Add a new property to Wikidata, or</p>
</li>
<li>
<p>Use an alternative (e.g., Schema.org, see Section&nbsp;7).</p>
</li>
</ul>
</li>
</ol>
<h3>5.2 Reconciling Property Values</h3>
<ul>
<li>
<p><strong>Automate with OpenRefine</strong>: For many properties (e.g., “artist_name” → <code inline="">wdt:P175</code>), OpenRefine can batch-match text values to Q-IDs.</p>
</li>
<li>
<p><strong>Data vs. Object Properties</strong>:</p>
<ul>
<li>
<p><strong>Object Property</strong>: Points to another Wikidata item (e.g., performer →&nbsp;<code inline="">wdt:P175</code>).</p>
</li>
<li>
<p><strong>Data Property</strong>: Stores literals (e.g., date of release → <code inline="">wdt:P577</code>).</p>
</li>
</ul>
</li>
<li>
<p><strong>Be mindful of databases that use names as data properties</strong> (e.g., TheSession often stores performer names as plain text under <code inline="">P175</code>). This can introduce ambiguity.</p>
</li>
</ul>
<h3>5.3 Using <code inline="">rdfs:label</code></h3>
<ul>
<li>
<p>Some local properties essentially duplicate <code inline="">rdfs:label</code> (e.g., “name,” “title”). It is often simpler to map them directly to <code inline="">rdfs:label</code> instead of a specialized property.</p>
</li>
<li>
<p>Benefit: LLM-driven SPARQL generation (LLM2SPARQL) often expects labels to be under <code inline="">rdfs:label</code>.</p>
</li>
</ul>
<h3>5.4 Avoiding “Super Nodes”</h3>
<ul>
<li>
<p>Overly generic nodes—where thousands of items link through the same property—can slow queries and complicate reconciliation.</p>
</li>
<li>
<p>Balance completeness with query performance. See discussion: <a href="https://github.com/DDMAL/linkedmusic-datalake/discussions/205">https://github.com/DDMAL/linkedmusic-datalake/discussions/205</a></p>
</li>
</ul>
<hr>
<h2>6. Leveraging Wikidata:WikiProject Music</h2>
<p>Consult the <a href="https://www.wikidata.org/wiki/Wikidata:WikiProject_Music">Wikidata:WikiProject Music</a> page for:</p>
<ol>
<li>
<p><strong>Commonly used properties</strong> in the music domain (e.g., recording, performer, label).</p>
</li>
<li>
<p><strong>Best practices</strong> for modeling music-related data.</p>
</li>
<li>
<p><strong>Examples of existing mappings</strong> that can serve as templates.</p>
</li>
</ol>
<hr>
<h2>7. Reconciling with Other Schemas and Ontologies</h2>
<p>When Wikidata lacks a suitable class or property, consider:</p>
<ol>
<li>
<p><strong>Schema.org</strong>: Widely adopted for web metadata.</p>
</li>
<li>
<p><strong>Music Ontology</strong> (Music Ont.): Focused on music-specific concepts (e.g., <code inline="">mo:Record</code>).</p>
</li>
<li>
<p><strong>Dublin Core</strong>: General-purpose for creative works (<code inline="">dc:title</code>, <code inline="">dc:creator</code>).</p>
</li>
</ol>
<p><strong>Priority Order</strong> (highest to lowest):</p>
<ol>
<li>
<p><strong>Wikidata</strong></p>
</li>
<li>
<p><strong>Music Ontology</strong></p>
</li>
<li>
<p><strong>Schema.org</strong></p>
</li>
<li>
<p><strong>Dublin Core</strong></p>
</li>
</ol>
<blockquote>
<p>If multiple schemas can represent the same concept, choose the one most common in your target ecosystem, or the one that best aligns with your query patterns.</p>
</blockquote>
<hr>
<h2>8. Special Situations and Advanced Modeling</h2>
<h3>8.1 Nested or Blank Node Structures</h3>
<p>Some sources (e.g., RISM) embed details in blank nodes. Example:</p>
<pre><code class="language-turtle">@prefix dcterms: &lt;http://purl.org/dc/terms/&gt; .
@prefix ns1: &lt;https://rism.online/api/v1#&gt; .

&lt;https://rism.online/sources/1000000001&gt;
    a ns1:Source ;
    ns1:hasRelationship [
        dcterms:relation &lt;https://rism.online/people/40005939&gt; ;
        ns1:hasRole &lt;http://id.loc.gov/vocabulary/relators/arr&gt;
    ] .
</code></pre>
<ul>
<li>
<p><strong><code inline="">ns1:hasRole</code></strong> is not a direct attribute of the source but modifies the relationship.</p>
</li>
<li>
<p><strong>Decision point</strong>: Model <code inline="">ns1:hasRole</code> as:</p>
<ol>
<li>
<p>A standalone property on an intermediate node, or</p>
</li>
<li>
<p>A nested structure that remains within the blank node.</p>
</li>
</ol>
</li>
</ul>
<p>Record your choice and document reasoning in the reconciliation sheet.</p>
<h3>8.2 Exact Matches and <code inline="">owl:sameAs</code></h3>
<p>To ensure full connectivity and reasoning in Virtuoso, insert both:</p>
<ul>
<li>
<p><strong><code inline="">wdt:P2888</code></strong> (exact match URL), and</p>
</li>
<li>
<p><strong><code inline="">owl:sameAs</code></strong> (OWL equivalence).</p>
</li>
</ul>
<p><strong>Example SPARQL Insert</strong>:</p>
<pre><code class="language-turtle">INSERT {
  GRAPH &lt;urn:reason.example&gt; {
    &lt;http://InstanceA_local&gt; &lt;http://property&gt; &lt;http://InstanceB_local&gt; .
    &lt;http://InstanceA_local&gt; owl:sameAs &lt;http://InstanceA_wiki&gt; .
    &lt;http://InstanceB_local&gt; owl:sameAs &lt;http://InstanceB_wiki&gt; .
  }
}
</code></pre>
<ul>
<li>
<p>When querying with reasoning (<code inline="">DEFINE input:same-as "yes"</code>), you will retrieve inferred triples from both direct and <code inline="">owl:sameAs</code> relationships.</p>
</li>
<li>
<p>See <a href="https://github.com/DDMAL/linkedmusic-datalake/issues/100">Issue&nbsp;#100</a> for details.</p>
</li>
</ul>
<hr>
<h2>9. Guidelines for Generating SPARQL with LLMs</h2>
<ul>
<li>
<p><strong>Explicitly check for IRIs</strong> when filtering object properties:</p>
<pre><code class="language-sparql">FILTER(isIRI(?performer))
</code></pre>
</li>
<li>
<p><strong>Verify property types</strong> (object vs. data) to prevent runtime errors or timeouts.</p>
</li>
<li>
<p><strong>Reference context</strong>: Always inspect how Wikidata uses a property (subject → property → object) and what classes appear in the context.</p>
</li>
</ul>
<hr>
<h2>10. Documentation and Audit Trail</h2>
<p>Maintain clear documentation for all reconciliation decisions:</p>
<ol>
<li>
<p><strong>Entity mappings</strong>: A spreadsheet linking local IDs and labels to Wikidata Q-IDs (and any other schemas).</p>
</li>
<li>
<p><strong>Property mappings</strong>: A table mapping local property names to Wikidata P-IDs, Schema.org terms, or Music Ontology classes.</p>
</li>
<li>
<p><strong>Decision notes</strong>: For each manual or ambiguous reconciliation, record:</p>
<ul>
<li>
<p>The local value or structure.</p>
</li>
<li>
<p>Candidate matches and rationale.</p>
</li>
<li>
<p>Final choice and any special modeling steps (e.g., blank nodes, nested properties).</p>
</li>
</ul>
</li>
</ol>
<p><em>End of Document</em></p></body></html>## 0. Overview of Schema Considerations

When reconciling data from CSV files, we lack a unified view of the underlying schema. This makes it essential to:

1. **Identify relationship-specific attributes** that link multiple entities.
2. **Detect redundant or duplicated properties** across different CSV exports.

These steps help ensure consistent modeling and avoid mismatches when mapping to external ontologies like Wikidata.

---

## 1. Detecting Relationship Attributes in CSVs

Some columns in a CSV file do not describe a single entity in isolation, but rather the link between two or more entities. These are *relationship-specific attributes*.

### 1.1 Why It Matters

* **Entities vs. Relationships**: Entity attributes belong solely to one entity (e.g., a person’s birth date). Relationship attributes describe a connection (e.g., the track number of a tune on a recording).
* **Impact on Reconciliation**: Mistaking a relationship attribute for an entity property can lead to incorrect mappings and loss of important links.

### 1.2 Example: Recording ↔ Tune

| recording\_id                                                                  | track | number | tune                 |
| ------------------------------------------------------------------------------ | ----- | ------ | -------------------- |
| [https://thesession.org/recordings/626](https://thesession.org/recordings/626) | 1     | 1      | Beidh Aonach Amarach |
| [https://thesession.org/recordings/626](https://thesession.org/recordings/626) | 1     | 2      | Bean An Ti Ar Lar    |
| [https://thesession.org/recordings/4](https://thesession.org/recordings/4)     | 1     | 1      | Johnny Boyle’s       |

* **`track`** and **`number`** depend on both a **recording** and a **tune**.
* These columns should be modeled as attributes of the *Recording–Tune* relationship, not of the Recording entity alone.

### 1.3 How to Handle

1. **Identify candidate columns**: Look for columns whose values repeat or vary only when combined with other entity identifiers.
2. **Annotate relationship fields**: Maintain a separate mapping or metadata note indicating that these columns belong to a relationship table or junction entity.
3. **Design reconciliation rules**: When matching to Wikidata or another ontology, create a distinct intermediate node for the relationship and attach these properties there.

---

## 2. Detecting Redundant Properties Across CSV Files

Multiple CSV downloads or exports from the same source can sometimes contain overlapping properties. For example, two spreadsheets might each include a “label\_name” column for releases.

### 2.1 Why It Matters

* **Inconsistent Values**: One file’s “label\_name” might be slightly different from another file’s due to typos or formatting, leading to mismatches.
* **Duplicate Effort**: Reconciling the same property twice wastes time and may introduce subtle differences in mappings.

### 2.2 How to Handle

1. **Compare column names and data types** across all CSV files for a given entity or dataset.
2. **Consolidate overlapping columns**: Choose one canonical column to represent a property (e.g., “release\_label”), and ignore or merge others.
3. **Record exceptions**: If two columns are semantically distinct (e.g., “label\_name” vs. “label\_organization”), keep both but clarify their difference in a metadata note.

---

## 3. Reconciling with Wikidata (Q and P Prefixes)

When mapping local entities and properties to Wikidata, follow these guidelines:

### 3.1 Namespace Best Practices

* **`wd:` (Entity prefix)** must point to `http://www.wikidata.org/entity/`.

  * ✅ `wd:Q482994`
  * ❌ `wd:https://www.wikidata.org/wiki/Q482994`

* **`wdt:` (Direct property prefix)** must point to `http://www.wikidata.org/prop/direct/`.

  * ✅ `wdt:P175`
  * ❌ `wdt:https://www.wikidata.org/wiki/Property:P175`

**Do not mix** HTTP vs. HTTPS or `/entity/` vs. `/wiki/` in these prefixes. Inconsistent URIs will not resolve in the Wikidata SPARQL endpoint.

### 3.2 Handling Ambiguous Entity Types

* **Example**: In TheSession, “recording” refers to an album, which is `wd:Q482994`. In Wikidata, “recorded music” is `wd:Q49017950`.
* **MusicBrainz** has both “recorded music” and “album” as separate concepts. Choose the Wikidata class that best matches your local meaning.

---

## 4. Reconciling Entities (Q Items)

### 4.1 Determine Entity Class/Type

1. **Identify each entity’s class** using SPARQL on interim RDF:

   ```sparql
   # Check the entity’s type
   ?entity wdt:P31 ?wikidataClass .
   ```
2. **Map local “type” columns** (if present) to appropriate Wikidata subclasses or instances.

   * If a CSV header lists “type” (e.g., “SeriesType”), treat it as a subtype of the main entity.
   * Rename ambiguous header names (e.g., “type” in MusicBrainz Series) to `typeOfContainedEntity` to avoid confusion with RDF’s `rdf:type`.

### 4.2 Choose Preferred Wikidata Item

* **When multiple candidates match**: Pick the one with the smaller Q-ID. Lower IDs tend to be more widely used and stable.
* **Log manual mappings**: Maintain a spreadsheet of local IDs → Wikidata Q-IDs, especially for items reconciled manually.

### 4.3 Record Keeping

* Create a reconciliation sheet with columns: `local_id`, `local_label`, `chosen_QID`, `reason_for_choice`.
* For controlled vocabularies (e.g., MusicBrainz label types like “Bootleg Production,” “Original Production,” etc.), record each term’s mapping explicitly.

---

## 5. Reconciling Properties (P Items)

### 5.1 Manual Matching for Properties

1. **Compare labels and descriptions**: Read the local property’s definition, then find candidate Wikidata properties.
2. **Verify domain and range**: Check `rdfs:domain` and `rdfs:range` on both your local property and the Wikidata candidate.

   * A valid match should have local domain/range **subset** of the Wikidata domain/range.
3. **Select or create**: If no suitable property exists, decide whether to:

   * Add a new property to Wikidata, or
   * Use an alternative (e.g., Schema.org, see Section 7).

### 5.2 Reconciling Property Values

* **Automate with OpenRefine**: For many properties (e.g., “artist\_name” → `wdt:P175`), OpenRefine can batch-match text values to Q-IDs.
* **Data vs. Object Properties**:

  * **Object Property**: Points to another Wikidata item (e.g., performer → `wdt:P175`).
  * **Data Property**: Stores literals (e.g., date of release → `wdt:P577`).
* **Be mindful of databases that use names as data properties** (e.g., TheSession often stores performer names as plain text under `P175`). This can introduce ambiguity.

### 5.3 Using `rdfs:label`

* Some local properties essentially duplicate `rdfs:label` (e.g., “name,” “title”). It is often simpler to map them directly to `rdfs:label` instead of a specialized property.
* Benefit: LLM-driven SPARQL generation (LLM2SPARQL) often expects labels to be under `rdfs:label`.

### 5.4 Avoiding “Super Nodes”

* Overly generic nodes—where thousands of items link through the same property—can slow queries and complicate reconciliation.
* Balance completeness with query performance. See discussion: [https://github.com/DDMAL/linkedmusic-datalake/discussions/205](https://github.com/DDMAL/linkedmusic-datalake/discussions/205)

---

## 6. Leveraging Wikidata\:WikiProject Music

Consult the [Wikidata\:WikiProject Music](https://www.wikidata.org/wiki/Wikidata:WikiProject_Music) page for:

1. **Commonly used properties** in the music domain (e.g., recording, performer, label).
2. **Best practices** for modeling music-related data.
3. **Examples of existing mappings** that can serve as templates.

---

## 7. Reconciling with Other Schemas and Ontologies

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

---

## 8. Special Situations and Advanced Modeling

### 8.1 Nested or Blank Node Structures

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

Record your choice and document reasoning in the reconciliation sheet.

### 8.2 Exact Matches and `owl:sameAs`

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
* See [[Issue #100](https://github.com/DDMAL/linkedmusic-datalake/issues/100)](https://github.com/DDMAL/linkedmusic-datalake/issues/100) for details.

---

## 9. Guidelines for Generating SPARQL with LLMs

* **Explicitly check for IRIs** when filtering object properties:

  ```sparql
  FILTER(isIRI(?performer))
  ```
* **Verify property types** (object vs. data) to prevent runtime errors or timeouts.
* **Reference context**: Always inspect how Wikidata uses a property (subject → property → object) and what classes appear in the context.

---

## 10. Documentation and Audit Trail

Maintain clear documentation for all reconciliation decisions:

1. **Entity mappings**: A spreadsheet linking local IDs and labels to Wikidata Q-IDs (and any other schemas).
2. **Property mappings**: A table mapping local property names to Wikidata P-IDs, Schema.org terms, or Music Ontology classes.
3. **Decision notes**: For each manual or ambiguous reconciliation, record:

   * The local value or structure.
   * Candidate matches and rationale.
   * Final choice and any special modeling steps (e.g., blank nodes, nested properties).