#####################################################################
#####################################################################
rm(list=ls())
setwd("E:/2025 Work Priorities/12-stomata/02-data")

data <- read.table("stomata_ven_0508.txt", stringsAsFactors = FALSE)
View(data)
all_snp <- lapply(split(data$V2, data$V1), function(x) paste0("SNP", x))
#install.packages("ggvenn")
library(ggvenn)
library(scales) 
library(ggsci)
mypal <- pal_npg("nrc", alpha=1)(10)
mypal
show_col(mypal,ncol=5)

pdf("stomata_ven03.pdf",20,20)
ggvenn(
  all_snp,
  show_elements = F,
  show_percentage = T,
  digits = 1,
  fill_color = c("#E64B35FF", "#4DBBD5FF", "#00A087FF", "#3C5488FF"),
  fill_alpha = 0.5,
  stroke_color = "white",
  stroke_alpha = 0.5,
  stroke_size = 0.5,
  stroke_linetype = "solid",
  set_name_color = "black",
  set_name_size = 10,
  text_color = "black",
  text_size = 8
)

dev.off()