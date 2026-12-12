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
  dir.create(file.path("results", "supp_a"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "supp_a", "results.txt")); on.exit(sink(), add = TRUE)
  if (!requireNamespace("plm", quietly = TRUE)) stop("Install package plm first")
  out_dir <- file.path("results", "supp_a")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "supp_a.csv")
  d <- read.csv(file.path("data", "supp_a.csv"))
  stopifnot(!anyNA(d))
  pd <- plm::pdata.frame(d, index = c("id", "year"))
  mp <- plm::plm(lngdp ~ gov + invest, data = pd,
                 model = "pooling")
  mf <- plm::plm(lngdp ~ gov + invest, data = pd,
                 model = "within", effect = "twoways")
  print(summary(mp)); print(summary(mf))
  stopifnot(all(is.finite(coef(mf))))
  print(sessionInfo())
}
run_analysis()
