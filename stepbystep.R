library(usethis)
library(devtools)
library(roxygen2)
library(testthat)

# change to the proper folder or directory
setwd("/Users/jaimelinton/Documents/DATA501/Assignment1")

# create package
usethis::create_package("A1data501")

# Create Source folder (in terminal)
'mkdir src'

# Move the .R files and the cpp files into proper folder

use_r("meanvar.R")
use_r("zzz.R") #rename the package
use_package("Rcpp", type="LinkingTo") #check appears in DESCRIPTION

use_rcpp() #ignore error

#Step 1:
#Create a namespace (We don't ever want to edit this file manually)
devtools::document()

# Step 2
Rcpp::compileAttributes()


# Add license:
usethis::use_mit_license()


#Step 3
devtools::document()
devtools::load_all()

# Check if exist in global environment. We want this to be FALSE
exists("functions", where=globalenv(), inherits=FALSE)

# Check command
# More extensive check
devtools::check()

# try package
mean_var(c(1, 2))
?mean_var

install()

# Open a new session and test
library(usethis)
library(testthat)
library(A1data501)
mean_var(c(1,2))

# Adding some unit-tests
use_testthat()

test_that("The package gives helpful errors for invalid inputs", {
  expect_error(mean_var(1), "Need at least two elements to compute sample variance")
} )

# You want to automatize this
# create a new R file in tests/testthat folder
# the name of this file must be: "test-mean_var.R"
# add the lines we used before and run command:
library(devtools)
test()

# Vignettes

usethis::use_vignette("my-vignette")


