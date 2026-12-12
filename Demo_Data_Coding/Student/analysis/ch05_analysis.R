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
  dir.create(file.path("results", "ch05"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch05", "results.txt")); on.exit(sink(), add = TRUE)
  if (!requireNamespace("nnet", quietly = TRUE)) stop("Install package nnet first")
  out_dir <- file.path("results", "ch05")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch05.csv")
  d <- read.csv(file.path("data", "ch05.csv"))
  stopifnot(!anyNA(d))
  d$mode <- factor(d$mode, levels = c("Bike", "Bus", "Car"))
  m <- nnet::multinom(mode ~ income, data = d, trace = FALSE)
  print(summary(m)); print(exp(coef(m)))
  new <- data.frame(income = c(1, 4))
  p <- predict(m, newdata = new, type = "probs")
  print(p)
  stopifnot(m$convergence == 0, all(p >= 0 & p <= 1),
            max(abs(rowSums(p) - 1)) < 1e-10)
  print(sessionInfo())
}
run_analysis()
