# AWK Matrix Totals

An AWK command-line utility that reads a comma-separated numeric matrix and reports totals for every row, every column, and the entire matrix. Rows may have different lengths; missing cells simply contribute nothing to later column totals.

## Files

- `matrix_totals.awk` — matrix summarizer
- `sample_matrix.csv` — sample input data

## Requirements

GNU Awk (`gawk`) or another POSIX-compatible AWK implementation.

## Run

```sh
awk -f matrix_totals.awk sample_matrix.csv
```

For the bundled sample, the grand total is `120`; row totals are `15`, `40`, and `65`, and column totals are `18`, `21`, `24`, `27`, and `30`.
