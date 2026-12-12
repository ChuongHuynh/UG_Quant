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
  dir.create(file.path("results", "ch04"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch04", "results.txt")); on.exit(sink(), add = TRUE)
  if (!requireNamespace("VGAM", quietly = TRUE)) stop("Install package VGAM first")
  out_dir <- file.path("results", "ch04")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch04.csv")
  d <- read.csv(file.path("data", "ch04.csv"))
  stopifnot(!anyNA(d))
  mt <- VGAM::vglm(spend ~ income,
                   family = VGAM::tobit(Lower = 0), data = d)
  mo <- lm(spend ~ income, data = d)
  print(VGAM::summaryvglm(mt)); print(summary(mo))
  print(mean(d$censored)); print(coef(mt, matrix = TRUE))
  b <- coef(mt, matrix = TRUE)
  stopifnot(all(is.finite(b)))
  print(sessionInfo())
}
run_analysis()
