# binders between Python, R, and venv dependency helpers
# ------------------------------------------------------

#' Create Virtual Environment Wrapper
#'
#' @param envname virtual environment to create
#' @param ... additional passes for `create_virtualenv`
#'
#' @return creation of virtual environment
#' @export
create_orion_env <- \(envname = "orion", ...) {
  reticulate::virtualenv_create(envname, ...)
}

#' Use Virtual Environment Wrapper
#'
#' @param envname virtual environment to use
#' @param ...  additional passes for `use_virtualenv`
#'
#' @return sets environment to virtualenv
#' @export
use_orion_env <- \(envname = "orion", ...) {
  reticulate::use_virtualenv(envname, ...)
}

#' Install orion
#'
#' @param envname virtual environment name
#' @param method  method defaults to "auto"
#' @param ...     additional passes for `py_install`
#'
#' @return installs to "orion" env by default
#' @export
install_orion_dependencies <- \(envname = "orion", method = "auto", ...) {
  reticulate::py_install(
    "git+https://github.com/Lexsi-Labs/Orion-MSP.git",
    envname = envname,
    method = method,
    ...
  )

    reticulate::py_install(
    "git+https://github.com/Lexsi-Labs/Orion-BiX.git",
    envname = envname,
    method = method,
    ...
  )
}
