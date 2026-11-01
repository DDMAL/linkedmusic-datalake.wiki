# Preservation and independent evaluation

Status reviewed **1 November 2026** against the local `linkedmusic-datalake`
checkout and `LINKEDMUSIC-HANDOFF.md`. This work preserves meanings supplied by
the sources and evaluates conversion and linking independently of SESEMMI.
It does not reconstruct roles or dates absent from the source.

## Implemented preservation work

Paths below are relative to the datalake repository's published
`preservation-repairs-2026-10-21` branch. The later DIAMM/SIMSSA/MusicBrainz changes
and documentation were pushed on 29 October and await merge in draft PR #473.
The geographic-name repair (`df7854fe`) and bounded organization/region location
repair (`6df2c7a6`) were subsequently pushed on 29 October. The root README
indexes all contracts and the handoff records each task's evidence, limits and
validation. The subsequent qualified city/region provenance repair, shared
evidence/lineage contract and these status updates are finalized locally;
their commits have not been pushed. The new contract paths below are available
in the local checkout pending publication.

| Area | Behavior | Contract |
| --- | --- | --- |
| RISM | Normalize complete Wikidata item IRIs; retain supplied topic matches and literal evidence. | `rism/doc/identifier_normalization.md` |
| MusicBrainz roles | Preserve 33 specific contributor predicates and named observations with source relationship JSON and qualifiers. Broad contributors use an explicit, separately scoped schema query. | `musicbrainz/doc/relationship_preservation.md`, `representation_review.md` |
| MusicBrainz identifiers | Normalize complete item URLs; validate auxiliary bare QIDs; preserve CSV text and isolate lookups by field/entity type. | `musicbrainz/doc/url_recognition.md`, `auxiliary_identifier_validation.md` |
| APSearch | Preserve original creation-period assertions and paired year bounds, including unresolved evidence and review flags. P571 is a start-year projection for supported ordered periods. | `ckg-apsearch/doc/creation-period-preservation.md` |
| Shared CSV converter | Recognize whole identifiers, honor explicit literal declarations and local prefixes, and preserve external URLs. Existing missing-value parsing remains a limit. | `shared/rdf_conversion/identifier_preservation.md` |
| Global Jukebox / SIMSSA | Keep alternative names as strings; keep SIMSSA original person labels and restrict person exact matches to canonical item IRIs. | `theglobaljukebox/doc/alternative_names_mapping.md`, `simssa/doc/person_identifier_mapping.md` |
| DIAMM | Validate bare QIDs; retain year/approximation observations, original person names/floruit, external-ID text, complete archive/person identifier lists, archive names/sigla and geographic names. Preserve organization/region locations under `diamm:organizationLocation`, and qualified city/region manuscript provenance under `diamm:sourceProvenance`. | `diamm/README.md` and its linked preservation contracts, including `diamm/doc/geographic_relationships.md` and `diamm/doc/source_provenance.md` |
| Independent evaluation | Six dataset manifests, fidelity/reconciliation protocol, 60-case review design, 14 competency query controls and explicit cross-dataset identifier joins. | `evaluation/README.md`, `evaluation/identifier_review.md` |
| Shared evidence/lineage | Machine-readable definitions keep source uncertainty, date approximation and processing flags distinct. Executable SHACL shapes validate DIAMM evidence and optional versioned lineage. | `shared/ontology/README.md`, `preservation.ttl`, `shapes.ttl` |

The shared-model prerequisite is defined and tested. The next bounded task is
geographic parent evidence/type routing.
Parent types need source evidence: the inspected
city serializer can issue a country URL for a general geographic parent.
Region-history replay, other unprotected fields, unmatched whole-QID export ambiguity and historical
affected counts remain unresolved. Consult the handoff before starting work;
it is updated after each completed task.

## Validation and publication

From the datalake repository root, after installing the Poetry environment:

```bash
poetry run python scripts/check_offline.py
```

On 1 November, after the shared contract/query controls, this passed **142 tests and 14 competency fixture queries**:
shared CSV/mappings/contracts 17, RISM 5, MusicBrainz 31, DIAMM 56, APSearch 11 and
evaluation 22. These use synthetic inputs, without source dumps, credentials,
a running triplestore or paid model calls. Dependency installation needs network
access. Historical test counts in individual contracts describe their dated runs.

[Draft PR #473](https://github.com/DDMAL/linkedmusic-datalake/pull/473) now includes
the later repairs and documentation commit `de1b8379`, pushed on 29 October.
It remains open, draft and unmerged. The
[published handoff](https://github.com/DDMAL/linkedmusic-datalake/blob/preservation-repairs-2026-10-21/LINKEDMUSIC-HANDOFF.md)
records publication and the new hosted CI run; the older 69-test pass applies
only to the previous published revision. Wiki commits `49ad0ad` and `5575645`
were also pushed to `master` on 29 October, publishing the policy update and
documentation refresh. The geographic-name wiki update was subsequently
published in `01d5717`. Geographic repairs `df7854fe` and `6df2c7a6` are now also
on the draft PR branch; earlier hosted runs do not validate these revisions.
Publishing or merging code does not deploy RDF.

The optional PROV-O profile requires actual retained snapshots, record selectors
and run manifests. Existing converters do not emit this lineage yet. Current
coarse origin links do not establish exact source versions. The candidate
SESEMMI context is tested with its parser/slicer but is not activated; application
schema/examples must change with the matching graph version. NLQ accuracy and
query cost remain unmeasured.

## Query compatibility

DIAMM's `diamm/doc/queries/source_provenance*.rq` templates preserve uncertain,
source-unflagged and unknown evidence, expose differing supported qualifiers
for one manuscript/place, and count distinct manuscripts and observations.
Explicit false is not independent verification; missing does not mean false.
Different dates may describe different events. Preserve both observations and
their qualifiers instead of selecting a winner. Manuscript counts across states
overlap and must not be summed.

- Keep source nodes and explicitly selected graphs in results. Support both
  direct canonical QIDs and one-hop P2888 matches where the dataset uses them.
  P2888 can target non-Wikidata identifiers and does not establish independently
  verified identity. See [[Cross-Database Queries]].
- A P767-only query omits the new MusicBrainz specific roles. Use
  `musicbrainz/doc/queries/pilot_contributors.rq` with the matching data/schema
  graphs for broad contributors; inspect observations for qualifier-sensitive
  questions. No global inference was enabled.
- Use APSearch's paired bounds for interval overlap. P571 alone only expresses
  the supported start-year projection; creation spans do not establish performance
  or recording-session dates. Generic CKG related-person links imply no role.
- DIAMM direct P569/P570 objects become `xsd:gYear` literals only when the source
  explicitly marks them non-approximate. Candidate year-item IRIs and uncertain
  years remain on observations. Names/floruit do not supply inferred dates;
  external identifiers and archive sigla remain strings. Geographic names retain
  exact string labels; empty names emit no label. Country matching hints do not
  create geographic relationships. Organization/region locations use the
  explicit `diamm:organizationLocation` predicate. City/region manuscript
  provenance now uses `diamm:sourceProvenance` observations with paired JSON,
  uncertainty and year bounds; legacy rows are explicitly unqualified. This
  replaces source-to-city P131, including legacy CSVs. Other city/country routes
  retain their mappings. No manuscript location is inferred through an organization.
  See `diamm/doc/source_provenance.md` for query migration and remaining limits.

## Work awaiting source snapshots

No stored dataset was regenerated or production graph changed by these repairs.
Resume historical work only when snapshot access is confirmed. The real
reconciliation review, source-fidelity measurements, full-dump compatibility and
conversion cost remain unmeasured. Synthetic query success is not a data-quality
score, and the 20 October bounded endpoint probes do not establish completeness.

Use the handoff's deployment checklist and each contract: record snapshot dates,
input hashes and conversion revisions; regenerate into separate outputs; inspect
source evidence and changed terms; back up existing graphs; then validate in
staging before replacement. Appending can retain old incorrect assertions.
Follow [[Importing and Updating Data on Virtuoso]] for loading mechanics.
Ontology diagrams/counts remain historical until remeasured after deployment.
SESEMMI schema context and examples need a separate, explicit update when the
new representation is deployed.
