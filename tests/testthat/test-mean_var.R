test_that("The package gives helpful errors for invalid inputs", {
  expect_error(mean_var(1), "Need at least two elements to compute sample variance")
} )
