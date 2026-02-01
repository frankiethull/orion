#' Fit Orion-MSP
#'
#' @param X a set of predictors
#' @param y a label
#' @param ... additional parameters to pass to the fitting engine
#'
#' @returns a fitted model
#'
#' @export
orion_msp_fit <- \(X, y, ...){

cls <- orion_msp$classifier$OrionMSPClassifier(...)

  cls$fit(X = as.matrix(X), y = y)
}


#' Fit Orion-BiX
#'
#' @param X a set of predictors
#' @param y a label
#' @param ... additional parameters to pass to the fitting engine
#'
#' @returns a fitted model
#'
#' @export
orion_bix_fit <- \(X, y, ...){

cls <- orion_bix$classifier$OrionBixClassifier(...)

  cls$fit(X = as.matrix(X), y = y)
}
