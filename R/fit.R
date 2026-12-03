#' Fitting a power-law distribution function to discrete data
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `power.law.fit()` was renamed to [fit_power_law()] to create a more
#' consistent API.
#' @inheritParams fit_power_law
#' @keywords internal
#' @export
power.law.fit <- function(
  x,
  xmin = NULL,
  start = 2,
  force.continuous = FALSE,
  implementation = c("plfit", "R.mle"),
  ...
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "power.law.fit()", "fit_power_law()")
  fit_power_law(
    x = x,
    xmin = xmin,
    start = start,
    force.continuous = force.continuous,
    implementation = implementation,
    ...
  )
} # nocov end
#   IGraph R package
#   Copyright (C) 2005-2012  Gabor Csardi <csardi.gabor@gmail.com>
#   334 Harvard street, Cambridge, MA 02139 USA
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program; if not, write to the Free Software
#   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
#   02110-1301 USA
#
###################################################################

###################################################################
# Pit a power-law (khmm a Yule really) distribution,
# this is a common degree distribution in networks
###################################################################

#' Fitting a power-law distribution function to discrete data
#'
#' `fit_power_law()` fits a power-law distribution to a data set.
#'
#' This function fits a power-law distribution to a vector containing samples
#' from a distribution (that is assumed to follow a power-law of course). In a
#' power-law distribution, it is generally assumed that \eqn{P(X=x)} is
#' proportional to \eqn{x^{-\alpha}}{x^-alpha}, where \eqn{x} is a positive
#' number and \eqn{\alpha}{alpha} is greater than 1. In many real-world cases,
#' the power-law behaviour kicks in only above a threshold value
#' \eqn{x_\text{min}}{xmin}. The goal of this function is to determine
#' \eqn{\alpha}{alpha} if \eqn{x_\text{min}}{xmin} is given, or to determine
#' \eqn{x_\text{min}}{xmin} and the corresponding value of \eqn{\alpha}{alpha}.
#'
#' `fit_power_law()` provides two maximum likelihood implementations.  If
#' the `algorithm` argument is \sQuote{`R.mle`}, then the BFGS
#' optimization (see [stats4::mle()]) algorithm is applied.  The additional
#' arguments are passed to the mle function, so it is possible to change the
#' optimization method and/or its parameters.  This implementation can
#' *not* to fit the \eqn{x_\text{min}}{xmin} argument, so use the
#' \sQuote{`plfit`} implementation if you want to do that.
#'
#' The \sQuote{`plfit`} implementation also uses the maximum likelihood
#' principle to determine \eqn{\alpha}{alpha} for a given \eqn{x_\text{min}}{xmin};
#' When \eqn{x_\text{min}}{xmin} is not given in advance, the algorithm will attempt
#' to find its optimal value for which the \eqn{p}-value of a Kolmogorov-Smirnov
#' test between the fitted distribution and the original sample is the largest.
#' The function uses the method of Clauset, Shalizi and Newman to calculate the
#' parameters of the fitted distribution. See references below for the details.
#'
#' `r lifecycle::badge("experimental")`
#'
#' Pass `p_value = TRUE` to include the p-value in the output.
#' This is not returned by default because the computation may be slow.
#'
#' @param x The data to fit, a numeric vector. For implementation
#'   \sQuote{`R.mle`} the data must be integer values. For the
#'   \sQuote{`plfit`} implementation non-integer values might be present and
#'   then a continuous power-law distribution is fitted.
#' @param xmin Numeric scalar, or `NULL`. The lower bound for fitting the
#'   power-law. If `NULL`, the smallest value in `x` will be used for
#'   the \sQuote{`R.mle`} implementation, and its value will be
#'   automatically determined for the \sQuote{`plfit`} implementation. This
#'   argument makes it possible to fit only the tail of the distribution.
#' @param start Numeric scalar. The initial value of the exponent for the
#'   minimizing function, for the \sQuote{`R.mle`} implementation. Usually
#'   it is safe to leave this untouched.
#' @param force_continuous Logical. Whether to force a continuous
#'   distribution for the \sQuote{`plfit`} implementation, even if the
#'   sample vector contains integer values only (by chance). If this argument is
#'   false, igraph will assume a continuous distribution if at least one sample
#'   is non-integer and assume a discrete distribution otherwise.
#' @param force.continuous `r lifecycle::badge("deprecated")` Use `force_continuous` instead.
#' @param p_value `r lifecycle::badge("experimental")`
#'
#'   Set to `TRUE` to compute the p-value with `algorithm = "plfit"`.
#' @param p.value `r lifecycle::badge("deprecated")` Use `p_value` instead.
#' @param p_precision `r lifecycle::badge("experimental")`
#'
#'   The desired precision of the p-value calculation. The
#'   precision ultimately depends on the number of resampling attempts. The
#'   number of resampling trials is determined by 0.25 divided by the square
#'   of the required precision. For instance, a required precision of 0.01
#'   means that 2500 samples will be drawn.
#' @param p.precision `r lifecycle::badge("deprecated")` Use `p_precision` instead.
#' @param algorithm Character scalar. Which implementation to use. See
#'   details below.
#' @param implementation `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param \dots Additional arguments, passed to the maximum likelihood
#'   optimizing function, [stats4::mle()], if the \sQuote{`R.mle`}
#'   implementation is chosen. It is ignored by the \sQuote{`plfit`}
#'   implementation.
#' @return Depends on the `algorithm` argument. If it is
#'   \sQuote{`R.mle`}, then an object with class \sQuote{`mle`}. It can
#'   be used to calculate confidence intervals and log-likelihood. See
#'   [stats4::mle-class()] for details.
#'
#'   If `algorithm` is \sQuote{`plfit`}, then the result is a
#'   named list with entries:
#'   \describe{
#'     \item{continuous}{
#'       Logical, whether the
#'       fitted power-law distribution was continuous or discrete.
#'     }
#'     \item{alpha}{
#'       Numeric scalar, the exponent of the fitted power-law distribution.
#'     }
#'     \item{xmin}{
#'       Numeric scalar, the minimum value from which the
#'       power-law distribution was fitted. In other words, only the values larger
#'       than `xmin` were used from the input vector.
#'     }
#'     \item{logLik}{
#'       Numeric scalar, the log-likelihood of the fitted parameters.
#'     }
#'     \item{KS.stat}{
#'       Numeric scalar, the test statistic of a Kolmogorov-Smirnov test
#'       that compares the fitted distribution with the input vector.
#'       Smaller scores denote better fit.
#'     }
#'     \item{KS.p}{
#'       Only for `p_value = TRUE`. Numeric scalar, the p-value of the Kolmogorov-Smirnov
#'       test. Small p-values (less than 0.05) indicate that the test rejected the
#'       hypothesis that the original data could have been drawn from the fitted
#'       power-law distribution.
#'     }
#'   }
#' @author Tamas Nepusz \email{ntamas@@gmail.com} and Gabor Csardi
#' \email{csardi.gabor@@gmail.com}
#' @seealso [stats4::mle()]
#' @references Power laws, Pareto distributions and Zipf's law, M. E. J.
#' Newman, *Contemporary Physics*, 46, 323-351, 2005.
#'
#' Aaron Clauset, Cosma R .Shalizi and Mark E.J. Newman: Power-law
#' distributions in empirical data. SIAM Review 51(4):661-703, 2009.
#' @family fit
#' @export
#' @keywords graphs
#' @examples
#'
#' # This should approximately yield the correct exponent 3
#' g <- sample_pa(1000) # increase this number to have a better estimate
#' d <- degree(g, mode = "in")
#' fit1 <- fit_power_law(d + 1, 10)
#' fit2 <- fit_power_law(d + 1, 10, algorithm = "R.mle")
#'
#' fit1$alpha
#' stats4::coef(fit2)
#' fit1$logLik
#' stats4::logLik(fit2)
#'
fit_power_law <- function(
  x,
  xmin = NULL,
  start = 2,
  force_continuous = FALSE,
  algorithm = c("plfit", "R.mle"),
  p_value = FALSE,
  p_precision = NULL,
  ...,
  force.continuous = deprecated(),
  p.value = deprecated(),
  p.precision = deprecated(),
  implementation = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: fit_power_law, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(force.continuous) || !base::missing(implementation) || !base::missing(p.value) || !base::missing(p.precision)) {
    # Pre-3.0.0 signature: fit_power_law(x, xmin, start, force.continuous, implementation, p.value, p.precision)
    .legacy_signature <- function(x, xmin, start, force.continuous, implementation, p.value, p.precision, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(x)) base::c(x = "x"),
        if (!base::missing(xmin)) base::c(xmin = "xmin"),
        if (!base::missing(start)) base::c(start = "start"),
        if (!base::missing(force.continuous)) base::c(force_continuous = "force.continuous"),
        if (!base::missing(implementation)) base::c(algorithm = "implementation"),
        if (!base::missing(p.value)) base::c(p_value = "p.value"),
        if (!base::missing(p.precision)) base::c(p_precision = "p.precision")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (base::length(.arg_extra) < .arg_handle$n_extra) .arg_extra <- base::rep("", .arg_handle$n_extra)
    .arg_explicit <- base::c("x", "xmin", "start", "force_continuous", "algorithm", "p_value", "p_precision", "force.continuous", "p.value", "p.precision", "implementation")[base::pmatch(.arg_extra, base::c("x", "xmin", "start", "force_continuous", "algorithm", "p_value", "p_precision", "force.continuous", "p.value", "p.precision", "implementation"), duplicates.ok = TRUE)]
    if (base::sum(base::is.na(.arg_explicit)) != ...length()) cli::cli_abort(base::c("Can't match this call to the pre-3.0.0 signature of {.fn fit_power_law}.", i = "Name its arguments."))
    .arg_explicit <- .arg_explicit[!base::is.na(.arg_explicit)]
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn fit_power_law} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(force.continuous)) lifecycle::deprecate_soft("3.0.0", "fit_power_law(force.continuous = )", "fit_power_law(force_continuous = )")
    if (!base::missing(implementation)) lifecycle::deprecate_soft("3.0.0", "fit_power_law(implementation = )", "fit_power_law(algorithm = )")
    if (!base::missing(p.value)) lifecycle::deprecate_soft("3.0.0", "fit_power_law(p.value = )", "fit_power_law(p_value = )")
    if (!base::missing(p.precision)) lifecycle::deprecate_soft("3.0.0", "fit_power_law(p.precision = )", "fit_power_law(p_precision = )")
  }
  # END GENERATED ARG_HANDLE

  algorithm <- igraph_match_arg(algorithm)

  if (algorithm == "r.mle") {
    if (isTRUE(p_value)) {
      cli::cli_abort(
        "{.arg p_value} is not supported for {.arg algorithm} = {.str R.mle}"
      )
    }
    power.law.fit.old(x, xmin, start, ...)
  } else if (algorithm == "plfit.p") {
    lifecycle::deprecate_stop(
      "2.1.0",
      'fit_power_law(implementation = "cannot be \\"plfit.p\\"")',
      I('`fit_power_law(implementation = "plfit", p.value = TRUE)`')
    )
  } else if (algorithm == "plfit") {
    xmin <- xmin %||% -1
    p_precision <- p_precision %||% 0.01
    power.law.fit.new(
      x,
      xmin = xmin,
      force.continuous = force_continuous,
      p.value = p_value,
      p.precision = p_precision
    )
  }
}

power.law.fit.old <- function(x, xmin = NULL, start = 2, ...) {
  if (length(x) < 2) {
    cli::cli_abort(
      "{.arg x} must be a vector of length at least 2, not {length(x)}."
    )
  }

  xmin <- xmin %||% min(x)

  n <- length(x)
  x <- x[x >= xmin]
  if (length(x) != n) {
    n <- length(x)
  }

  #  mlogl <- function(alpha) {
  #    if (xmin > 1) {
  #      C <- 1/(1/(alpha-1)-sum(beta(1:(xmin-1), alpha)))
  #    } else {
  #      C <- alpha-1
  #    }
  #    -n*log(C)-sum(lbeta(x, alpha))
  #  }

  mlogl <- function(alpha) {
    C <- 1 / sum((xmin:10000)^-alpha)
    -n * log(C) + alpha * sum(log(x))
  }

  alpha <- stats4::mle(mlogl, start = list(alpha = start), ...)

  alpha
}

power.law.fit.new <- function(
  data,
  xmin = -1,
  force.continuous = FALSE,
  p.value = FALSE,
  p.precision = 0.01
) {
  # Argument checks
  data <- as.numeric(data)
  xmin <- as.numeric(xmin)
  force.continuous <- as.logical(force.continuous)

  on.exit(.Call(Rx_igraph_finalizer))
  # Function call
  res <- .Call(
    Rx_igraph_power_law_fit_new,
    data,
    xmin,
    force.continuous,
    p.value,
    p.precision
  )

  res
}
