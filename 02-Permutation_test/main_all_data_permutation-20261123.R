rm(list=ls())
setwd("D:/permutation-20261123")

source("RE_dataload_func.R", encoding="UTF-8")
source("FVT-MLE.R", encoding="UTF-8")
source("RE_permu_plot_func.R", encoding="UTF-8")
source("permutation_func.r", encoding="UTF-8")

data <- data.load("all_data_transfer-20261123.csv", "genotype_new.csv")

colnames_pheno <- colnames(data$pf1)

if (interactive()) View(data$pf1)
trait_index <- seq_along(colnames_pheno)
marker_interval <- c(1L, nrow(data$markerf))
n_perm <- 1000L

scan_file <- file.path("..", "QTL-analysis", "all_data_transfer_QTL_20261123.RData")
if (!file.exists(scan_file)) stop("scan_file：", scan_file)
scan <- new.env(parent=emptyenv())
load(scan_file, envir=scan)
if (!identical(scan$data$pf1, data$pf1) ||
    !identical(scan$data$markerf, data$markerf) ||
    !identical(scan$data$marker.info, data$marker.info)) {
  stop("ERROR")
}
result_MLE <- scan$result_MLE
if (!is.list(result_MLE) || length(result_MLE) != length(trait_index) ||
    (!is.null(names(result_MLE)) && !identical(names(result_MLE), colnames_pheno)) ||
    !all(vapply(result_MLE, function(x) {
      (is.matrix(x) || is.data.frame(x)) &&
        nrow(x) == marker_interval[2] && ncol(x) >= 3L && all(is.finite(x[,3]))
    }, logical(1)))) {
  stop("ERROR")
}
rm(scan)

set.seed(20261123L)
permutation_list <- setNames(vector("list", length(trait_index)), colnames_pheno)
for (i in trait_index) {
  cat("\n：", colnames_pheno[i], "\n")
  res_perm <- permu(data, marker_interval, i, n_perm=n_perm)
  permutation_list[[i]] <- res_perm
}

save.image("all_data_QTL_permutaiton-20261123.RData")
