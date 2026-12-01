astsa.col <- function(col = 1, alpha = 1, wheel = FALSE, pie = FALSE, num,
                      sat = NULL, val = NULL, ...){
  # a numeric 'col' indexes the astsa palette (recycled); otherwise it is a color name or hex
  base <- if (is.numeric(col)) .astsa.palette[(col - 1) %% 8 + 1] else col

  if (!wheel){
    culers <- adjustcolor(base, alpha.f = alpha)
  } else {
    if (missing(num)){
      if (!interactive()) stop("'num' (the number of colors) is required when wheel = TRUE")
      num <- readline(prompt = "How many colors do you want? ")
    }
    num <- suppressWarnings(as.integer(num))
    if (is.na(num) || num < 1) stop("'num' must be a positive integer")
    if (length(base) > 1){
      warning("only the first color of 'col' is used to make a color wheel")
      base <- base[1]
    }
    hv     <- drop(rgb2hsv(col2rgb(base)))        # named h, s, v
    s      <- if (is.null(sat)) hv[["s"]] else sat
    v      <- if (is.null(val)) hv[["v"]] else val
    hues   <- (hv[["h"]] + (0:(num - 1)) / num) %% 1
    culers <- hsv(hues, s, v, alpha = alpha)
  }
  if (pie) pie(rep(1, length(culers)), col = culers, ...)
  invisible(culers)
}