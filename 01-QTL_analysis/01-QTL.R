rm(list=ls())
setwd("E:/2025 Work Priorities/12-stomata/06-Response/07-QTL_normality/QTL-analysis")

####################################################################
####################################################################
source("RE_dataload_func.R")
source("FVT-ANOVA-FUNC.R")
source("RE_plot_func.R")
source("FVT-MLE.R")

library("grid")

data <- data.load("E:/2025 Work Priorities/12-stomata/06-Response/07-QTL_normality/QTL-analysis/all_data_transfer-20261123.csv",
                  "E:/2025 Work Priorities/12-stomata/06-Response/07-QTL_normality/QTL-analysis/genotype_new.csv")

colnames_pheno <- colnames(data$pf1)
View(data$pf1)

####################################################################################
####################################################################################
####################################################################################
##########-------------MLE--------------#############
result_MLE <- list()

for (i in 1:49){
  # i=8
  res <- MLE(data,c(1,6446),i) 
  result_MLE[[i]] <- res 
}

save.image("all_data_transfer_QTL_20261123.RData")

View(result_MLE)
###################################################################################
###################################################################################
###################################################################################
############################################################################
for (i in 1:49){
  # i=46
  filename <- paste("Manhattan_MLE_20261126_",colnames_pheno[i],".pdf",sep="")
  man.plot(data,result_MLE[[i]][,3],filename,20,20)
}