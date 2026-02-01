
#' S3 prediction method for MSP fit
#'
#' @param fit a orion_msp fit
#' @param X predictors
#' @param type either raw or proba
#' @param ... a placeholder
#'
#' @returns predictions
#'
#' @export
predict.orion_msp.sklearn.classifier.OrionMSPClassifier <- \(fit, X, type = "raw", ...){
  if(type == "raw"){
  fit$predict(X = as.matrix(X))
  } else if(type == "proba"){
  fit$predict_proba(as.matrix(X))
  }
}




#' S3 prediction method for BiX fit
#'
#' @param fit a orion_bix fit
#' @param X predictors
#' @param type either raw or proba
#' @param ... a placeholder
#'
#' @returns predictions
#'
#' @export
predict.orion_bix.sklearn.classifier.OrionBixClassifier <- \(fit, X, type = "raw", ...){
  if(type == "raw"){
  fit$predict(X = as.matrix(X))
  } else if(type == "proba"){
  fit$predict_proba(as.matrix(X))
  }
}