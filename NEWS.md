# rgph 0.2.0

## R interface

### bug fixes and refactors

An unconditional nullification of `name` in `as_reeb_graph.igraph()` was
removed, and an imprecise conditional for assigning `"name"` in
`as_igraph.reeb_graph()` was fixed.

### new features

A `matrix` method for `reeb_graph_pairs()` takes the same input as
`as_reeb_graph()`.

The logical-valued `sublevel` argument and attribute have been deprecated in
favor of the character-valued `level_set`.

## Java bindings

### bug fixes and refactors

`reeb_graph_pairs()` is revised as follows:
* uses full strings for Java class names
* coerces index values to integer (before adding 1)

`MergePairingCLI.mainR()` and `PPPairingCLI.mainR()` are revised as follows:
* clear static result fields at the start of each call
* throw exceptions to R as errors, rather than being silenced

## Java source

### precision

All Java classes involved in Reeb graph construction, conditioning, pairing, and
result serialization now encode scalar values as `double`s instead of `float`s,
and the bindings have been updated to pass `double[]` arrays instead of
`float[]`.

This change ensures that passes across bindings and Java computations preserve
the double precision native to R. New tests verify that values degraded at float
precision are preserved at double precision.

### configuration

The `R_BIN` path variable in the configuration files is properly substituted
into the `JAVAC` and `JAR` paths.

# rgph 0.1.0

* Initial CRAN submission.
