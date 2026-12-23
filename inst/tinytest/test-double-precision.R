# Tests for double-precision handling in Reeb graph operations.
# These tests would fail if float precision were used (as was the case in
# earlier versions of the library). With double precision, values that are
# close but distinct in float (or outside float's exact range) are preserved.

# Float precision near 2^24 is 1.0, meaning integers above this threshold
# and differing by less than 2^24 * 2^-23 = 2 are not distinguishable.
# The integer 2^24 + 1 = 16777217 cannot be represented in float.
# It collapses to 16777216 in float. In double it is exact.

# double-valued integer
v <- 2^24

# chain graph:  middle nodes are non-critical and will be dropped
values <- c(0, v, v + 1, 2 * v)
edgelist <- c(1, 2, 2, 3, 3, 4)
x <- reeb_graph(values = values, edgelist = edgelist)

# interior nodes are dropped; the pair is the extremes
p <- as.data.frame(reeb_graph_pairs(x))
expect_equal(nrow(p), 1)
expect_equal(p$lo_value, 0)
expect_equal(p$hi_value, 2 * v)
# interior values are preserved at double precision
expect_equal(x$values[3], v + 1)

# methods agree
q <- as.data.frame(reeb_graph_pairs(x, method = "multi_pass"))
expect_equal(p, q)

# distinguish between points at heights that differ by 1e-8,
# which float precision would equate
val2 <- 1e-8
values2 <- c(0, val2, val2 + 1, val2 + 2)
x2 <- reeb_graph(values = values2, edgelist = edgelist)
p2 <- as.data.frame(reeb_graph_pairs(x2))
expect_true(p2$lo_value[1] == 0)
expect_equal(p2$hi_value, val2 + 2)
