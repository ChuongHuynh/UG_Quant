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
  dir.create(file.path("results", "ch03"), recursive = TRUE, showWarnings = FALSE)
  sink(file.path("results", "ch03", "results.txt")); on.exit(sink(), add = TRUE)

  out_dir <- file.path("results", "ch03")
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  csv_file <- file.path("data", "ch03.csv")
  d <- read.csv(file.path("data", "ch03.csv"))
  stopifnot(!anyNA(d))
  ml <- glm(join ~ income + edu, data = d,
            family = binomial(link = "logit"))
  mp <- glm(join ~ income + edu, data = d,
            family = binomial(link = "probit"))
  print(summary(ml)); print(summary(mp)); print(AIC(ml, mp))
  new <- data.frame(income = c(2, 6), edu = 12)
  print(predict(ml, new, type = "response"))
  p <- predict(ml, type = "response")
  ame <- mean(p * (1 - p)) * coef(ml)["income"]
  print(c(AME_income = ame))
  stopifnot(ml$converged, all(p > 0 & p < 1),
            coef(ml)["income"] > 0)
  print(sessionInfo())
}
run_analysis()
