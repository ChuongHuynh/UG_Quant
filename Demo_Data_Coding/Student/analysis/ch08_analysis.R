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
  dir.create(file.path("results", "ch08"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch08", "results.txt")); on.exit(sink(), add = TRUE)
  if (!requireNamespace("plm", quietly = TRUE)) stop("Install package plm first")
  if (!requireNamespace("lmtest", quietly = TRUE)) stop("Install package lmtest first")
  out_dir <- file.path("results", "ch08")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch08.csv")
  d <- read.csv(file.path("data", "ch08.csv"))
  stopifnot(!anyNA(d))
  pd <- plm::pdata.frame(d, index = c("id", "time"))
  mp <- plm::plm(y ~ x + z, data = pd, model = "pooling")
  mf <- plm::plm(y ~ x + z, data = pd, model = "within")
  mr <- plm::plm(y ~ x + z, data = pd, model = "random")
  print(cbind(Pooled = coef(mp)[c("x", "z")],
              FEM = coef(mf), REM = coef(mr)[c("x", "z")]))
  print(plm::phtest(mf, mr))
  print(lmtest::coeftest(mf, vcov. = plm::vcovHC(mf,
    method = "arellano", type = "HC1", cluster = "group")))
  stopifnot(all(is.finite(coef(mf))))
  print(sessionInfo())
}
run_analysis()
