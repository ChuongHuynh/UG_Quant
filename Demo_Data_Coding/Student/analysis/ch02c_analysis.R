# Analysis only. Read the supplied CSV; do not generate data.
run_analysis <- function() {
  root <- Sys.getenv("QUANT_STUDENT_ROOT", unset = "")
  if (!nzchar(root)) {
    arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    if (!length(arg)) stop("Run from Student or set QUANT_STUDENT_ROOT")
    file <- gsub("~+~", " ", sub("^--file=", "", arg[1]), fixed = TRUE)
    root <- dirname(dirname(normalizePath(file)))
  }
  old_dir <- getwd(); on.exit(setwd(old_dir), add = TRUE)
  setwd(root)
  dir.create(file.path("results", "ch02c"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch02c", "results.txt")); on.exit(sink(), add = TRUE)

  out_dir <- file.path("results", "ch02c")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch02c.csv")
  d <- read.csv(file.path("data", "ch02c.csv"))
  stopifnot(!anyNA(d))
  d$ln_income <- log(d$income)
  m0 <- lm(ln_income ~ edu, data = d)
  m1 <- lm(ln_income ~ edu + urban + size, data = d)
  print(summary(m1)); print(anova(m0, m1))
  print(confint(m1))
  stopifnot(nobs(m1) == nrow(d),
            all(is.finite(coef(m1))))
  pdf(file.path(out_dir, "demo.pdf"), width = 8, height = 5,
      family = "Palatino")
  plot(fitted(m1), resid(m1), xlab = "Fitted log income",
       ylab = "Residual"); abline(h = 0, lty = 2)
  dev.off()
  print(sessionInfo())
}
run_analysis()
