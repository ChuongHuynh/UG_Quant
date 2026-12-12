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
  dir.create(file.path("results", "supp_b"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "supp_b", "results.txt")); on.exit(sink(), add = TRUE)

  out_dir <- file.path("results", "supp_b")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "supp_b.csv")
  d <- read.csv(file.path("data", "supp_b.csv"))
  stopifnot(!anyNA(d))
  s <- aggregate(revenue ~ city + group, d, sum)
  print(s)
  mat <- xtabs(revenue ~ group + city, data = s)
  pdf(file.path(out_dir, "demo.pdf"), width = 8, height = 5,
      family = "Palatino")
  barplot(mat, beside = TRUE, legend.text = rownames(mat),
          col = c("#4C78A8", "#F58518"),
          xlab = "City", ylab = "Simulated revenue")
  dev.off()
  stopifnot(abs(sum(s$revenue) - sum(d$revenue)) < 1e-8)
  print(sessionInfo())
}
run_analysis()
