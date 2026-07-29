# rgph 0.2.0

This upgrade was supported by OpenCode.

## R

### bug fixes and refactors

An unconditional nullification of `name` in `as_reeb_graph.igraph()` was removed, and an imprecise conditional for assigning `"name"` in `as_igraph.reeb_graph()` was fixed.

### new features

A `matrix` method for `reeb_graph_pairs()` takes the same input as `as_reeb_graph()`.

## R-Java interface

### bug fixes and refactors

`reeb_graph_pairs()` is revised as follows:
* uses full strings for Java class names
* coerces index values to integer (before adding 1)

`MergePairingCLI.mainR()` and `PPPairingCLI.mainR()` are revised as follows:
* clear static result fields at the start of each call
* throw exceptions to R as errors, rather than being silenced

## Calculations

### precision

All Java classes involved in Reeb graph construction, conditioning, pairing,
and result serialization now use `double` instead of `float` for scalar values.
The R-Java interface has been updated to pass `double[]` arrays instead of
`float[]`. Integer-typed and class fields (vertex IDs, edge indices, global
IDs, node types) are unchanged.

This change ensures that scalar function values flow through the algorithm
without degradation from double (R's native storage mode) to single precision.
Applications requiring the full precision of IEEE 754 binary64 arithmetic will
now be correctly supported.

A test (`test-double-precision.R`) verifies that values near and above the
float precision threshold (e.g., `2^24 + 1`) are faithfully round-tripped.

# rgph 0.1.0

* Initial CRAN submission.
