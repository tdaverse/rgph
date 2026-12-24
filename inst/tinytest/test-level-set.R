# check the `level_set` argument (and the deprecated `sublevel` argument)

x <- reeb_graph(
  values = c(0, .4, .6, 1),
  edgelist = c( 1,2, 1,3, 2,4, 3,4 )
)
expect_silent({ p_sub <- reeb_graph_pairs(x) })
expect_equal(attr(p_sub, "level_set"), "sublevel")
expect_true(attr(p_sub, "sublevel"))
expect_silent({
  p_default_vec <- reeb_graph_pairs(x, level_set = c("sublevel", "superlevel"))
})
expect_equal(p_default_vec, p_sub, check.attributes = FALSE)
expect_silent({ p_sub_abbr <- reeb_graph_pairs(x, level_set = "sub") })
expect_equal(p_sub_abbr, p_sub, check.attributes = FALSE)

expect_silent({ p_sup <- reeb_graph_pairs(x, level_set = "superlevel") })
expect_equal(attr(p_sup, "level_set"), "superlevel")
expect_false(attr(p_sup, "sublevel"))
expect_silent({ p_sup_abbr <- reeb_graph_pairs(x, level_set = "sup") })
expect_equal(p_sup_abbr, p_sup, check.attributes = FALSE)
expect_false(isTRUE(all.equal(
  unname(p_sub[["value"]]),
  unname(p_sup[["value"]])
)))
expect_equal(unname(p_sub[["value"]]), unname(p_sup[["value"]][, 2:1]))

expect_error(reeb_graph_pairs(x, level_set = "s"))

expect_warning({ p_sub_lgl <- reeb_graph_pairs(x, sublevel = TRUE) })
expect_equal(p_sub_lgl, p_sub, check.attributes = FALSE)
expect_equal(attr(p_sub_lgl, "level_set"), "sublevel")
expect_true(attr(p_sub_lgl, "sublevel"))

expect_warning({ p_sup_lgl <- reeb_graph_pairs(x, sublevel = FALSE) })
expect_equal(p_sup_lgl, p_sup, check.attributes = FALSE)
expect_equal(attr(p_sup_lgl, "level_set"), "superlevel")
expect_false(attr(p_sup_lgl, "sublevel"))

expect_warning({
  p_both <- reeb_graph_pairs(x, sublevel = FALSE, level_set = "sublevel")
})
expect_equal(p_both, p_sub, check.attributes = FALSE)
expect_equal(attr(p_both, "level_set"), "sublevel")
expect_error(reeb_graph_pairs(x, sublevel = NA))
expect_error(reeb_graph_pairs(x, sublevel = 1))

expect_warning({ p_pos_sup <- reeb_graph_pairs(x, FALSE) })
expect_equal(p_pos_sup, p_sup, check.attributes = FALSE)
expect_equal(attr(p_pos_sup, "level_set"), "superlevel")
expect_warning({ p_pos_sub <- reeb_graph_pairs(x, TRUE) })
expect_equal(p_pos_sub, p_sub, check.attributes = FALSE)
expect_error(reeb_graph_pairs(x, NA))

el <- cbind(c(1L, 1L, 2L, 3L), c(2L, 3L, 4L, 4L))
expect_silent({
  p_matrix <- reeb_graph_pairs(
    el, level_set = "superlevel", values = c(0, .4, .6, 1)
  )
})
expect_equal(p_matrix, p_sup, check.attributes = FALSE)

expect_silent({ ph_sub <- reeb_graph_persistence(x) })
expect_equal(ph_sub$metadata$filtration, "extended lower-star sublevel")
expect_silent({ ph_sup <- reeb_graph_persistence(x, level_set = "sup") })
expect_equal(ph_sup$metadata$filtration, "extended lower-star superlevel")
expect_warning({ ph_sup_lgl <- reeb_graph_persistence(x, sublevel = FALSE) })
expect_equal(ph_sup_lgl, ph_sup, check.attributes = FALSE)
expect_warning({ ph_pos_sup <- reeb_graph_persistence(x, "value", FALSE) })
expect_equal(ph_pos_sup, ph_sup, check.attributes = FALSE)

p_old <- p_sup
attr(p_old, "level_set") <- NULL
expect_silent({ ph_old <- reeb_graph_persistence(p_old) })
expect_true(grepl("super", ph_old$metadata$filtration))
