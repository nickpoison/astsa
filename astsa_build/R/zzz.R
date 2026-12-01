.astsa.palette <- c("black","#F6483C","#00BA38","#1874cd","#0D9AC0","#cd1874","#CD7118","gray62")

.onLoad <- function(libname, pkgname){ palette(.astsa.palette) }

.onUnload <- function(libpath){  # restore default palette
		 palette("default")
		 }

.onAttach <- function(libname, pkgname){
  msg <- paste0(
    "!!! WARNING !!!\n",
    "dplyr masks stats::filter and stats::lag\n which time series analysts use often.\n",
    "  To take them back use:\n   filter = stats::filter;  lag = stats::lag\n\n",
    "  (dplyr's versions stay available as dplyr::filter and dplyr::lag),\n",
    "  or load dplyr with:  library(dplyr, exclude = c(\"filter\", \"lag\"))")
  if ("package:dplyr" %in% search()) {
    packageStartupMessage(msg)
  } else {
    setHook(packageEvent("dplyr", "attach"),
            function(...) packageStartupMessage(msg))
  }
}


# below were used for `stats::pairs` in `ar.boot` and `ar.mcmc` and
#    maybe elsewhere, but `tspairs` has replaced these in v2.3
#
# .panelcor is in the printed 5th edition of tsa5 for something else
#   as astsa:::.panelcor so it has to remain, but
# .panelhist is no longer used - it's here in case we missed something

.panelcor <- function(x, y, ...){
usr <- par("usr") 
par(usr = c(0, 1, 0, 1))
r <- round(cor(x, y), 2)
text(0.5, 0.5, r, cex = 1.5)
}


.panelhist <- function(x, ...){
    usr <- par("usr") 
    par(usr = c(usr[1:2], 0, 1.5) )
    h <- hist(x, plot = FALSE)
    breaks <- h$breaks; nB <- length(breaks)
    y <- h$counts; y <- y/max(y)
    rect(breaks[-nB], 0, breaks[-1], y, ...)
}

