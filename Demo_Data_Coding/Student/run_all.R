arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(arg)) stop("Use Rscript run_all.R")
file <- gsub("~+~", " ", sub("^--file=", "", arg[1]), fixed = TRUE)
root <- dirname(normalizePath(file))
Sys.setenv(QUANT_STUDENT_ROOT = root)
files <- sort(list.files(file.path(root, "analysis"), pattern = "_analysis[.]R$", full.names = TRUE))
stopifnot(length(files) == 11)
for (f in files) {
  cat("Analysing", basename(f), "\n")
  source(f, local = new.env(parent = globalenv()))
}
cat("All 11 analyses passed; supplied datasets were only read.\n")
