rm(list = ls())
setwd("E:/2025 Work Priorities/12-stomata/02-data/03-correlation analysis")

library(RColorBrewer)
library(corrplot)
library(ggplot2)
library(grid)
data <- read.table("new_data_20260410.txt", header = TRUE)
group <- read.table("new_group_20260410.txt", header = TRUE)

View(data)
View(group)

col <- brewer.pal(n = 8, name = "RdGy")

coltext <- c("#66009b", "#B2182B", "#00defc", "#ff9933")

group$color <- coltext[factor(group$Type, levels = c("SMST",
                                                     "CVST",
                                                     "SAT",
                                                     "PT"))]

variable_color <- group[match(colnames(data), group$Variable)[-1], ]$color

data_log <- log10(data[, -1] + 0.000001)
cor <- cor(data_log, use = 'pairwise.complete.obs', method = 'pearson')
#View(cor)

p.mat <- cor.mtest(cor, conf.level = .95)$p

dev.new(width = 10, height = 10, unit = "in")
layout(matrix(c(1, 2), 1), widths = c(3, 1))


re_cor <- read.csv("re_cor_20260402-2.csv",header=T)
re_p <- read.csv("re_p.mat_20260402-2.csv",header=T)
View(re_cor)
View(re_p)

rownames(re_cor) <- re_cor$X
re_cor <- re_cor[, -1]

cor_matrix <- as.matrix(re_cor)

desired_order <- c(
  "SL", "SW", "SA", "SP", "SLW", "PL", "PW", "PA", "PP", "PLW", "GCW", "GCA", "GCP", "GCLW",
  "SL_CV", "SW_CV", "SA_CV", "SP_CV", "SLW_CV", "PL_CV", "PW_CV", "PA_CV", "PP_CV", "PLW_CV", 
  "GCW_CV", "GCA_CV", "GCP_CV", "GCLW_CV",
  "SHE", "NSHE", "SEve", "SDiv", "SAgg", "SD", "SC",
  "Chla", "Chlb", "Car", "vH", "vP700", "Fs", "FoP", "Phi2", "qL", "NPQt", "FmP", "Ltem", "LEF", "SPAD"
)

cor_matrix_ordered <- cor_matrix[desired_order, desired_order]

cor_matrix_ordered[1:5, 1:5]
View(cor_matrix_ordered)
write.csv(cor_matrix_ordered, "re_cor_ordered_0418.csv", row.names = TRUE)

ree_p <- read.csv("re_p.mat_20260402-2.csv", header = TRUE, row.names = 1)

desired_order <- c(
  "SL", "SW", "SA", "SP", "SLW", "PL", "PW", "PA", "PP", "PLW", "GCW", "GCA", "GCP", "GCLW",
  "SL_CV", "SW_CV", "SA_CV", "SP_CV", "SLW_CV", "PL_CV", "PW_CV", "PA_CV", "PP_CV", "PLW_CV",
  "GCW_CV", "GCA_CV", "GCP_CV", "GCLW_CV",
  "SHE", "NSHE", "SEve", "SDiv", "SAgg", "SD", "SC",
  "Chla", "Chlb", "Car", "vH", "vP700", "Fs", "FoP", "Phi2", "qL", "NPQt", "FmP", "Ltem", "LEF", "SPAD"
)

re_p_ordered <- ree_p[desired_order, desired_order]

re_p_ordered[1:5, 1:5]
#ree_p_ordered <- cbind(rownames(re_p_ordered),re_p_ordered)
 
View(re_p_ordered)
write.csv(re_p_ordered, "re_p_ordered0418.csv", row.names = TRUE)

cor_matrix_ordered <- as.matrix(cor_matrix_ordered)
re_p_ordered <- as.matrix(re_p_ordered)


corrplot(cor_matrix_ordered, method = "square", type = "upper", order = "original",
         p.mat = re_p_ordered, sig.level = 0.1, insig = "blank",
         col = col, cl.pos = "b",
         tl.col = variable_color, tl.cex = 0.7,
         mar = c(0, 0, 0, 1))
p1 <- recordPlot()

p2 <- ggplot(group, aes(x = 10, y = seq_along(Variable))) +
  geom_rect(aes(xmin = 0, xmax = 0.4,
                ymin = seq_along(Variable) - 0.5, ymax = seq_along(Variable) + 0.5,
                fill = factor(Type, levels = c("SMST",
                                               "CVST",
                                               "SAT",
                                               "PT")),
                color = factor(Type, levels = c("SMST",
                                                "CVST",
                                                "SAT",
                                                "PT")))) +
  geom_text(aes(x = 0.5, y = seq_along(Variable), label = Variable),
            hjust = 0, size = 2.5, color = "black") +
  scale_fill_manual(values = coltext) +
  scale_color_manual(values = coltext) +
  annotate("text", x = 0.2, y = 7.5, label = "SMST", size = 4, color = "white", angle = 90) +
  annotate("text", x = 0.2, y = 21.5, label = "CVST", size = 4, color = "white", angle = 90) +
  annotate("text", x = 0.2, y = 32, label = "SAT", size = 4, color = "black", angle = 90) +
  annotate("text", x = 0.2, y = 42, label = "PT", size = 4, color = "black", angle = 90) +
  xlab(NULL) + ylab(NULL) +
  scale_y_reverse() +
  theme_void() +
  theme(legend.position = "none")
p2
pdf("all_heatmap20260418.pdf", width = 10, height = 8)
p1
vie1 <- viewport(width = 0.38, height = 0.585, x = 0.9, y = 0.36)
print(p2, vp = vie1)
par(mar = c(1, 1, 1, 1))
dev.off()

