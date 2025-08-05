library("Rcpp")

# Read from Data-set

# Documentation

#' mean_var
#'
#' Calculates mean and variance from user-provided array
#'
#' @param x A numeric array.
#' @return Returns the mean and variance of the array, using built-in R functions, comparing to my own functions.
#' @export
mean_var <- function(x){
  sample2 <- x
  # Convert to the correct format
  sample3 <- as.numeric(sample2)

  # Test my_function A
  valA <- my_function_A(sample3)

  # Test my_function B
  valB <- my_function_B(sample3)

  # Create Output
  print(paste("Function A Results: ",  my_function_A(sample3)))
  print(paste("Function B Results: ",  my_function_B(sample3)))
  print(paste("Mean: ",  mean(sample3)))
  print(paste("Variance: ",  var(sample3)))

}
