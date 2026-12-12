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
  dir.create(file.path("results", "ch06"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch06", "results.txt")); on.exit(sink(), add = TRUE)
  if (!requireNamespace("MASS", quietly = TRUE)) stop("Install package MASS first")
  out_dir <- file.path("results", "ch06")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch06.csv")
  d <- read.csv(file.path("data", "ch06.csv"))
  stopifnot(!anyNA(d))
  d$sat <- ordered(d$sat, levels = c("Low", "Medium", "High"))
  m <- MASS::polr(sat ~ quality, data = d,
                  method = "logistic", Hess = TRUE)
  print(summary(m)); print(exp(coef(m)))
  new <- data.frame(quality = c(-1, 1))
  p <- predict(m, newdata = new, type = "probs")
  print(p)
  stopifnot(m$convergence == 0,
            max(abs(rowSums(p) - 1)) < 1e-10)
  print(sessionInfo())
}
run_analysis()
