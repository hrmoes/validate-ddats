# =============================================================================
# FIGURE 4 - calibration of D-DATS (primary analysis, complete cases, N = 164)
# Exact coefficients from the development study (Moes et al. 2023).
#
# Writes figures/calibration_plot_cc_exact.svg, .pdf and .png. Called from
# Calibration_Analysis_R.ipynb; can also be run on its own (Rscript figure4_calibration.R)
# from this folder, after 01_main_analysis.ipynb has written data/cal_plot_exact.csv.
# =============================================================================

suppressMessages(library(CalibrationCurves))   # val.prob.ci.2
dir.create("figures", showWarnings = FALSE)

cc <- read.csv("data/cal_plot_exact.csv")

# Colours as in thesis.mplstyle: D-DATS blue for the flexible curve and its band,
# slate for axes and the ideal line, ink for text and the logistic line.
INK   <- "#2E3A4A"
SLATE <- "#47596E"
DDATS <- "#0072B2"
DDATS_BAND <- "#0072B233"   # 20% alpha, as the ROC band in Figure 3

# val.prob.ci.2 hardcodes the confidence band as rgb(177, 177, 177, 177), with no
# argument to change it. A copy with only that colour swapped keeps every
# computation untouched; stopifnot guards against the call moving in the source.
.vp_src <- deparse(val.prob.ci.2, width.cutoff = 500L)
.grey_band <- "rgb(177, 177, 177, 177, maxColorValue = 255)"
stopifnot(sum(lengths(regmatches(.vp_src, gregexpr(.grey_band, .vp_src, fixed = TRUE)))) == 2)
val_prob_house <- eval(parse(text = gsub(.grey_band, sprintf('"%s"', DDATS_BAND),
                                         .vp_src, fixed = TRUE)))
environment(val_prob_house) <- environment(val.prob.ci.2)

draw_figure4 <- function() {
  # fg colours axes, ticks and the risk-distribution spikes; col is what the
  # package's legend and the 0/1 labels inherit.
  par(mar = c(3.6, 3.6, 0.6, 0.6), mgp = c(2.2, 0.7, 0), bty = "l",
      fg = SLATE, col = INK, col.axis = INK, col.lab = INK)
  res <- val_prob_house(
    cc$prob_ddats_exact, cc$expertpanel,
    length.seg = 5,
    logistic.cal = TRUE,
    col.log = INK, lty.log = 1, lwd.log = 1,
    col.smooth = DDATS, lwd.smooth = 2,
    col.ideal = SLATE, lty.ideal = 2, lwd.ideal = 1,
    statloc = FALSE,          # the package box is replaced by the annotation below
    legendloc = c(0.5, 0.2),  # default (0.5, 0.27) sat on the logistic line
    xlab = "Predicted probability",
    ylab = "Observed proportion"
  )
  # Intercept and slope as reported in Results, from the same object. The package
  # box is not drawn: it adds a c-statistic with a parametric interval next to the
  # bootstrap interval of Figure 3.
  ic <- res$Calibration$Intercept
  sl <- res$Calibration$Slope
  annotation <- sprintf(
    "Calibration intercept: %.2f (%.2f to %.2f)\nCalibration slope: %.2f (%.2f to %.2f)",
    ic[1], ic[2], ic[3], sl[1], sl[2], sl[3])
  text(0.03, 0.98, labels = annotation, adj = c(0, 1), cex = 0.85, col = INK)
  invisible(res)
}

for (dev_fun in list(
  function() svg("figures/calibration_plot_cc_exact.svg", width = 4.5, height = 4.5, pointsize = 9),
  function() pdf("figures/calibration_plot_cc_exact.pdf", width = 4.5, height = 4.5, pointsize = 9),
  function() png("figures/calibration_plot_cc_exact.png", width = 4.5, height = 4.5, units = "in",
                 res = 300, pointsize = 9)
)) {
  dev_fun()
  res <- draw_figure4()
  invisible(dev.off())
}

ic <- res$Calibration$Intercept; sl <- res$Calibration$Slope
cat(sprintf("Figure 4 written (svg, pdf, png). Intercept %.2f (%.2f to %.2f); slope %.2f (%.2f to %.2f)\n",
            ic[1], ic[2], ic[3], sl[1], sl[2], sl[3]))
