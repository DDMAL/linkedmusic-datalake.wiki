# General Notes
- These guidelines were written with the main goal of creating a first pass of the datalake. As such, the focus is on broad, not thorough reconciliation.
- Our current focus is on gathering as many databases as possible into our datalake, so focus on automatic over manual reconciliation.
- These guidelines were written after initial reconciliation exploration, and so any reconciliation done before the creations of these guidelines may not match all guidelines. Going forward, it is recommended to follow these guidelines for consistency.

# OpenRefine Tips and Tricks
> Note: [Here is a good tutorial](https://youtu.be/sAS0_RQSmms?si=eN39Hd8qy3QNo65S) for OpenRefine reconciliation

## 1. Splitting columns
- Determine how to split columns based off of the data type/predicate used, if possible
  - For CSV files, this also means one property per column
- For multi-valued cells, use `Edit cells > Split multi-valued cells...`
- Columns may be split using a regex as the separator
  - Use `|` (pipe) as the "or" operator between separators
  - Make sure to select "regular expression"

## 2. Filling down
- After splitting cells, relevant data can be transferred using `Edit cells > Fill down`
- Only fill down data on primary key columns or columns where there is NO missing data!

## 3. Preserving original data before pre-processing and reconciliation
- This step is done after splitting any multi-valued cells
  - It is performed before pre-processing so that during RDF conversion, the original value can be used if the data is unreconciled
- Before reconciling a column, duplicate it using `Edit column > Add column based on this column...`
  - Name the column by using the original column name and adding "_original"

## 4. Choosing QIDs for reconciliation
- Make sure you are in "rows" mode when reconciling!
- Start with the most specific applicable category to reconcile against
- If performing multiple passes, re-reconcile against only remaining unreconciled cells
  - Use `Reconcile > Facet > By judgment` and select "None" to filter for only unreconciled cells
- Be careful when reconciling against no particular type, especially if you do not have a relevant property to aid you

## 5. Using properties for reconciliation
- Some columns may contain data useful to reconciling other columns, such as RISM IDs or ISO values
  - It is also possible to add columns based on other columns to aid in reconciliation
- Do not use too many properties though, as each property lengthens reconciliation time and does not inherently provide value
> Note: `country` (P17) is different from `located in the administrative territorial entity` (P131) in WikiData

## 6. Matching data
- In general, err on the conservative side and use `Best candidate's score` ranges of 99-100 for automatic reconciliation
- Make sure to scan each reconciled column to see if it makes sense to broaden the score range
  - Depending on the QIDs reconciled against, OpenRefine's judgment of a score may vary

## 7. Exporting the data
- We currently export the data as CSV files in preparation for RDF conversion
- Use `Export > Custom tabular...`
  - For each reconciled column, select `Matched entity's ID` to preserve QIDs
  - Make sure to select CSV as the download option
  - Before downloading the file, copy and save the export JSON code for future use

## 8. JSON history and export files
- OpenRefine allows users to save reconciliation history and export history JSON data that can later be imported and automatically executed
- For each reconciled file, save both of these JSON files for future use

# After reconciliation
- See [RDF Conversion Guidelines](https://github.com/DDMAL/linkedmusic-datalake/wiki/RDF-Conversion-Guidelines) for converting reconciled CSV files into the desired RDF format