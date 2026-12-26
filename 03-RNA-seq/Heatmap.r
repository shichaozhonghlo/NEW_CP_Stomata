rm(list=ls());
library(openxlsx)
library(dplyr)

#install.packages("pheatmap")
setwd("E:/2025 Work Priorities/12-stomata/02-data/10-RNA-seq-analysis")
#install.packages("pheatmap")
library(pheatmap)
mydata3.GO <- as.data.frame((read.csv("RNA-seq-data-1219.csv")[,-1]))
View(mydata3.GO)

DE <- mydata3.GO[,c(5:7,9:10)]
#View(DE)
row.names(DE) <- mydata3.GO$SNP_GO1

DE[DE>300 & DE<400] <- 200
DE[DE>400 & DE<500] <- 216
DE[DE>500 & DE<600] <- 226
DE[DE>600 & DE<700] <- 236
DE[DE>700 & DE<800] <- 246
DE[DE>800] <- 256

sum(is.na(DE))
sum(is.infinite(as.matrix(DE)))

DE[is.na(DE)] <- 0

row_sums <- apply(DE, 1, sum)
col_sums <- apply(DE, 2, sum)

DE <- DE[row_sums > 0, ]

annotation.row <- data.frame(InteractionType=factor(mydata3.GO[,1]));
row.names(annotation.row) <- mydata3.GO$SNP_GO1
# ann_colors = list(Trait.class = c(Growth.trait = "darkgreen", 
#                                   Shape.trait = "#D6D600",
#                                   Colour.trait ="#BD00BD"))
#ann.colors = list(InteractionType = c(COM="#EFC000",  NEU="#868686", COV="#0073C2" ))

# ann.colors = list(InteractionType = c(SAT = "#34DC9A",
#                                      PT = "#527F9E",
#                                SMST = "#FFA025",
#                                Colocated = "#FA6C4C",
#                                PT = "#9D94FD"))

ann.colors = list(InteractionType = c(SAT = "#34DC9A",
                                      PT = "#527F9E",
                                      SMST = "#FA6C4C"))
#Colocated
# png("DE_log.png", width=500, height=500, res=120)
# pheatmap(log2(DE+1),scale = "row",border=NA,show_rownames=F,
#          color = colorRampPalette(c(c("blue","white","red")))(50))
# dev.off()
#png("DE.blue.red.all.png", width=600, height=1200, res=120)
pdf("stomata_heatmap13-5.pdf",16,4)
p <- pheatmap(log2(DE+0.05),scale = "row",
            show_rownames=T,
            color = colorRampPalette(c("purple", "white", "orange"))(100),
            display_numbers=T,
            number_format="%.3f",
            border="white",
            fontsize_number=12,
            number_color="#262626",
            fontsize_col = 12,
            fontsize_row = 12,
            fontsize=12,#legend font size
            angle_col = 270,
            annotation_row = annotation.row, 
            annotation_colors = ann.colors)
dev.off()

############################################################################

rm(list=ls())
library(openxlsx)
library(dplyr)
###====================================
#install.packages("pheatmap")
setwd("E:/2025 Work Priorities/12-stomata/02-data/10-RNA-seq-analysis")
#install.packages("pheatmap")
library(pheatmap)
mydata3.GO <- as.data.frame((read.csv("RNA-seq-data-heatmap-1219.csv")[,-1]))
View(mydata3.GO)

DE <- mydata3.GO[,c(5:9)]
#View(DE)
row.names(DE) <- mydata3.GO$SNP_GO1

DE[DE>300 & DE<400] <- 200
DE[DE>400 & DE<500] <- 216
DE[DE>500 & DE<600] <- 226
DE[DE>600 & DE<700] <- 236
DE[DE>700 & DE<800] <- 246
DE[DE>800] <- 256

sum(is.na(DE))
sum(is.infinite(as.matrix(DE)))

DE[is.na(DE)] <- 0

row_sums <- apply(DE, 1, sum)
col_sums <- apply(DE, 2, sum)

DE <- DE[row_sums > 0, ]

annotation.row <- data.frame(InteractionType=factor(mydata3.GO[,1]));
row.names(annotation.row) <- mydata3.GO$SNP_GO1
# ann_colors = list(Trait.class = c(Growth.trait = "darkgreen", 
#                                   Shape.trait = "#D6D600",
#                                   Colour.trait ="#BD00BD"))
#ann.colors = list(InteractionType = c(COM="#EFC000",  NEU="#868686", COV="#0073C2" ))

ann.colors = list(InteractionType = c(SMST="#34DC9A",CVST="#527F9E",PT="#FFA025",Colocated="#FA6C4C",SAT="#9D94FD"))


pdf("stomata_heatmap13-8.pdf", 16, 4)

p <- pheatmap(
  log2(DE + 0.05),
  scale = "row",
  cluster_rows = TRUE,
  clustering_distance_rows = "correlation",
  clustering_method = "average",

  cluster_cols = FALSE,
  
  show_rownames = TRUE,
  
  color = colorRampPalette(
    c("#60268B", "#FCFBF9", "#DB6414")
  )(101),
  
  breaks = seq(-2, 2, length.out = 102),
  
  display_numbers = TRUE,
  number_format = "%.3f",
  border_color = "white",
  fontsize_number = 12,
  number_color = "#262626",
  fontsize_col = 12,
  fontsize_row = 12,
  fontsize = 12,
  angle_col = "0",
  
  annotation_row = annotation.row,
  annotation_colors = ann.colors
)

dev.off()

source(
  "E:/2025 Work Priorities/12-stomata/02-data/10-RNA-seq-analysis/Fig9_AB.R",
  encoding = "UTF-8"
)
p <- plot_fig9(
  DE,
  annotation.row,
  ann.colors,
  file = "stomata_heatmap13-6_AB.pdf"
)
print(p$panel_B)












