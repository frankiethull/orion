orion_msp <- NULL
orion_bix <- NULL

.onLoad <- function(libname, pkgname) {
  orion_msp <<- reticulate::import(
    "orion_msp.sklearn",
    delay_load = TRUE
  )

  orion_bix <<- reticulate::import(
    "orion_bix.sklearn",
    delay_load = TRUE
  )

}
