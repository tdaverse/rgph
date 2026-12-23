# chain graph: middle nodes are non-critical and will be unpaired
el <- c(1, 2, 2, 3, 3, 4)

# integer intervals
ht <- c(0, 1, 2, 3)
x <- reeb_graph(ht, el)
p <- reeb_graph_pairs(x)
# float precision: PASS; double precision: PASS
expect_identical(unname(p$value[, "lo"]), ht[1])
expect_identical(unname(p$value[, "hi"]), ht[4])

# distinguish between points at heights that differ by 1e-8,
# which float precision would equate
eps <- 1e-8
# double precision detects difference
expect_false(identical(0, eps))

# perturb by (in)detectably small values
ht_eps <- ht + c(-1, 0, 0, 1) * eps
x <- reeb_graph(ht_eps, el)
p <- reeb_graph_pairs(x)
# float precision: FAIL; double precision: PASS
expect_identical(unname(p$value[, "lo"]), ht_eps[1])
expect_identical(unname(p$value[, "hi"]), ht_eps[4])

# distinguish between vertices at integer intervals past 2^24,
# which float precision would equate
n <- 2^24
# double precision detects difference
expect_false(identical(n, n + 1))

# (in)detectably increment at large values
ht_n <- ht + n
x <- reeb_graph(ht_n, el)
p <- reeb_graph_pairs(x)
# float precision: FAIL; double precision: PASS
expect_identical(unname(p$value[, "lo"]), ht_n[1])
expect_identical(unname(p$value[, "hi"]), ht_n[4])
