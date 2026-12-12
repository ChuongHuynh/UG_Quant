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
  dir.create(file.path("results", "ch02b"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch02b", "results.txt")); on.exit(sink(), add = TRUE)

  out_dir <- file.path("results", "ch02b")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch02b.csv")
  d <- read.csv(file.path("data", "ch02b.csv"))
  stopifnot(!anyNA(d))
  print(aggregate(income ~ urban, data = d,
    FUN = function(x) c(n = length(x), mean = mean(x),
                        median = median(x), sd = sd(x))))
  print(cor(d[c("income", "edu", "size")]))
  print(t.test(income ~ urban, data = d))
  pdf(file.path(out_dir, "demo.pdf"), width = 8, height = 5,
      family = "Palatino")
  boxplot(income ~ urban, data = d, names = c("Rural", "Urban"),
          xlab = "Area", ylab = "Simulated income")
  dev.off()
  print(sessionInfo())
}
run_analysis()
