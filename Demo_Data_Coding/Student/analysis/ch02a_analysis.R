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
  dir.create(file.path("results", "ch02a"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch02a", "results.txt")); on.exit(sink(), add = TRUE)

  out_dir <- file.path("results", "ch02a")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch02a.csv")
  d <- read.csv(file.path("data", "ch02a.csv"))
  stopifnot(!anyNA(d))
  x <- read.csv(csv_file)
  x$area <- factor(x$urban, levels = 0:1,
                   labels = c("Rural", "Urban"))
  x$ln_income <- log(x$income)
  x_small <- subset(x, size <= 3,
                    select = c(id, edu, area, income))
  print(head(x)); print(str(x)); print(summary(x$income))
  print(head(x_small))
  stopifnot(nrow(x) == 200, !anyNA(x$ln_income))
  print(sessionInfo())
}
run_analysis()
