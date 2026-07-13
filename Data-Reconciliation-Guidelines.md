# Data Reconciliation Guidelines

How we align entities across our source datasets to Wikidata, and the OpenRefine workflow we use to do it.

## What is data reconciliation and why do we use it?

Data reconciliation is the process of comparing data from various sources to find and fix inconsistencies and discrepancies. Because we combine datasets from many sources, reconciling the data lets us adopt one shared standard for entities across all of them. For LinkedMusic, that standard is Wikidata. Because we are not the authors of our source datasets, we limit ourselves to *entity* reconciliation — we do not modify the information inside a dataset, we only match its entities to Wikidata.

As an example: multiple datasets may reference Baroque composer [Johann Sebastian Bach](https://en.wikipedia.org/wiki/Johann_Sebastian_Bach). One dataset may use "J. S. Bach", another "Johann Sebastian Bach", a third "JS Bach", and a fourth simply "Bach". By matching all of these to the Wikidata QID [Q1339](https://www.wikidata.org/wiki/Q1339), any query about this composer finds every reference across every ingested dataset.

> Wikidata provides a useful baseline for standardization, but it remains incomplete. One area for future work is to augment Wikidata with entities and properties relevant to LinkedMusic's datasets. See the [Additional Tasks section of the Project Status page](https://github.com/DDMAL/linkedmusic-datalake/wiki/Project-Status#additional-tasks).

## Reconciliation philosophy

These are the principles behind our reconciliation decisions. They exist because our first goal is breadth — assembling a first-pass data lake across as many databases as possible — rather than exhaustive per-entity accuracy.

- **Broad, not thorough.** These guidelines were written to produce a *first pass* of the data lake. Favour broad coverage over exhaustive reconciliation.
- **Automatic over manual.** Since the current focus is gathering as many databases as possible, we prefer automatic reconciliation over hand-matching.
- **Entity-only.** We match entities; we do not edit the source data.
- **~1 minute per item.** During initial ingestion, do **not** spend more than ~1 minute on any single item. If the correct entity is not immediately apparent, leave the value as a string literal and record it (see [Record keeping](#record-keeping)) for later investigation. When several candidates match, the QID that is more widely used and more stable tends to be correct — this is often the *smaller* QID.
- **Lean on MusicBrainz where possible.** Going forward, it is recommended to base Wikidata reconciliation on MusicBrainz's, since it is a large, already-reconciled database and provides a good baseline for standardization. MusicBrainz has compiled lists of [instruments](https://musicbrainz.org/instruments) and [music genres](https://musicbrainz.org/genres).

> Reconciliation done before these guidelines existed may not follow all of them. Going forward, follow these guidelines for consistency.

## Working in OpenRefine

We use [OpenRefine](https://openrefine.org/) with the **Wikidata reconciliation service** to semi-automatically match entities to QIDs. Refer to the [OpenRefine manual's Reconciling page](https://openrefine.org/docs/manual/reconciling) for all reconciliation functions. Two useful video walkthroughs: [reconciliation tutorial](https://youtu.be/sAS0_RQSmms?si=eN39Hd8qy3QNo65S) and [Wikimedia/Edinburgh tutorial](https://www.youtube.com/watch?v=wfS1qTKFQoI&ab_channel=WikimedianinResidence-UniversityofEdinburgh).

### Increasing memory allocation

Before working with large files, increase OpenRefine's memory allocation — see the manual's [Increasing memory allocation](https://openrefine.org/docs/manual/installing#increasing-memory-allocation) section. 8 GB (8192 MB) is a good default; use a machine capable of it.

### 1. Splitting columns

- Determine how to split columns based on the data type/predicate used, if possible.
  - For CSV files, this means one property per column.
- For multi-valued cells, use `Edit cells > Split multi-valued cells...`
- Columns may be split using a regex as the separator.
  - Use `|` (pipe) as the "or" operator between separators.
  - Make sure to select "regular expression".

### 2. Preserving original data before pre-processing and reconciliation

- Do this after splitting any multi-valued cells, and before pre-processing, so that during RDF conversion the original value can be used when the data is unreconciled.
- Before reconciling a column, duplicate it using `Edit column > Add column based on this column...`
  - Name the copy after the original column with an `_original` suffix.

### 3. Choosing QIDs for reconciliation

- Make sure you are in "rows" mode when reconciling.
- Start with the most specific applicable category to reconcile against.
- If performing multiple passes, re-reconcile against only the remaining unreconciled cells.
  - Use `Reconcile > Facet > By judgment` and select "None" to filter for only unreconciled cells.
- Be careful when reconciling against no particular type, especially if you do not have a relevant property to aid you.

### 4. Using properties for reconciliation

- Some columns contain data useful for reconciling other columns, such as RISM IDs or ISO values.
  - You can also add columns based on other columns to aid reconciliation.
- Do not use too many properties, though — each property lengthens reconciliation time and does not inherently add value.

> `country` (P17) is different from `located in the administrative territorial entity` (P131) in Wikidata.

### 5. Reformatting data

- You do not need OpenRefine's "fill down" option; this can be done during RDF conversion (see [[RDF Conversion Guidelines]]).
- Similarly, do not prepend prefixes to make complete URIs at this stage — that also happens during RDF conversion.
- When reformatting dates, times, and coordinates, follow the formatting rules for `xsd:date`, `xsd:dateTime`, and `geo:wktLiteral` respectively:
  - `xsd:date` and `xsd:dateTime` need ISO 8601 formatting (e.g. `2025-08-15` and `2025-08-15T14:28:55`).
  - `geo:wktLiteral` needs the syntax `Point({lon} {lat})` (e.g. `Point(-73.572 45.505)`).

### 6. Matching data

- In general, err conservative: use a `Best candidate's score` range of 99–100 for automatic reconciliation.
- Scan each reconciled column to see whether it makes sense to broaden the score range. Depending on the QIDs reconciled against, OpenRefine's scoring may vary.

### 7. Exporting the data

- We export reconciled data as CSV files in preparation for RDF conversion.
- Use `Export > Custom tabular...`
  - For each reconciled column, select `Matched entity's ID` to preserve QIDs.
  - Select CSV as the download option.
  - Before downloading, copy and save the export JSON for future use.

### 8. Saving and reusing operation history

OpenRefine lets you save both the **operation history** and the **export template** as JSON, then replay them later — to redo reconciliation, or to reconcile an updated version of the same dataset. This only works if the column names match. For each reconciled file, save both JSON files. (Our saved history and export files live under `<subproject>/openrefine/` in the repo.)

**Extracting a sequence of steps** — select the steps you want to keep and extract them; a `.json` file appears in your browser's download folder. Keep it. Do not edit its contents unless you know what you're doing.

<img width="1440" height="778" alt="Extract operation history menu" src="https://github.com/user-attachments/assets/edf8c970-84f2-4c3a-8231-e94e69178076" />
<img width="1440" height="778" alt="Selecting steps to extract" src="https://github.com/user-attachments/assets/5de9a5e1-0859-400c-b352-b777eefe78b8" />

**Applying a saved sequence** — apply the saved steps to redo reconciliation or to reconcile an updated version of the same dataset, provided all column names are the same. Choose the `.json` file containing the steps, and wait for OpenRefine to finish.

<img width="1440" height="778" alt="Apply operation history menu" src="https://github.com/user-attachments/assets/183862b1-23a1-438d-8fdc-5cd67bfa0205" />
<img width="1440" height="778" alt="Choosing the saved steps file" src="https://github.com/user-attachments/assets/e115cfb1-9520-48c9-9cca-4a5ac3a4c38d" />
<img width="800" height="448" alt="Confirming the applied steps" src="https://github.com/user-attachments/assets/b62da3d3-ae05-4afb-83bf-bab379530be1" />
<img width="1440" height="778" alt="Steps applied" src="https://github.com/user-attachments/assets/94e79ce7-f0e0-4e2a-a44b-4beb478493e6" />

## Handling tricky cases

### Detecting redundant properties across files

Multiple CSV downloads or exports from the same source can contain properties whose values overlap. For example, two spreadsheets might each include a `label_name` column for releases, and two releases might have the same `label_name` value. This matters because inconsistent values — one release's `label_name` slightly different from another's, despite being the same label — duplicate reconciliation effort and can cause subtle mapping differences.

To handle this:

1. **Compare column names and data types** across all CSV files for a given entity or dataset.
2. **Consolidate overlapping columns**: choose one canonical column to represent a property (e.g. `release_label`) and ignore or merge the others.
3. **Record exceptions**: if two columns are semantically distinct (e.g. `label_name` vs. `label_organization`), keep both but note the difference.

### Handling ambiguous entity types

Choose the Wikidata class that best matches the *local* meaning of the term.

- **Example**: in TheSession, "recording" refers to an album (`wd:Q482994`), whereas Wikidata's "recorded music" is `wd:Q49017950`.
- **MusicBrainz** has both "recorded music" and "album" as separate concepts, so be deliberate about which you pick.

### Determining entity class/type

1. **Identify each entity's class** using SPARQL on the interim RDF:

   ```sparql
   # Check the entity's type
   ?entity wdt:P31 ?wikidataClass .
   ```

2. **Map local "type" columns** (if present) to appropriate Wikidata subclasses or instances.
   - If a CSV header lists a "type" (e.g. `SeriesType`), treat it as a subtype of the main entity.
   - Rename ambiguous headers (e.g. `type` in MusicBrainz Series) to something like `typeOfContainedEntity` to avoid confusion with RDF's `rdf:type`.

### Record keeping

- Keep a running document of unclear entities and judgement calls (per the ~1-minute rule above); these are investigated more thoroughly at a later stage.
- Create a reconciliation sheet with columns `local_id`, `local_label`, `chosen_QID`, `reason_for_choice`.
- For controlled vocabularies (e.g. MusicBrainz label types like "Bootleg Production", "Original Production"), record each term's mapping explicitly.

## After reconciliation

See [[RDF Conversion Guidelines]] for converting reconciled CSV files into the RDF format we load into Virtuoso.
