rm(list=ls())
library(openxlsx)
library(dplyr)

#install.packages("pheatmap")
setwd("E:/2025 Work Priorities/12-stomata/02-data/10-RNA-seq-analysis")
#install.packages("pheatmap")
library(pheatmap)
mydata3.GO <- as.data.frame((read.csv("RNA-seq-data-1219-3.csv")[,-1]))
#View(mydata3.GO)

DE <- mydata3.GO[,c(5:9)]
#View(DE)
row.names(DE) <- mydata3.GO$SNP_GO1


#############################################################
#############################################################
#rm(list=ls())
#A <- read.csv("gene expression.csv",row.names='ID')[1:20,]
A<-DE
# unique(mydata3.GO$mydataQTL2_ID)
rownames(A) <- mydata3.GO$mydataQTL2_ID
View(A)
gene_name1<-c()
gene_name2<-c()
cor_r<-c()
pvalue<-c()
for (i in 1:nrow(A)){
  # i=1
  for(r in i:nrow(A)){
    g1=rownames(A)[i]
    g2=rownames(A)[r]
    c_r=cor(as.numeric(A[i,]),as.numeric(A[r,]),method="pearson")
    p=cor.test(as.numeric(A[i,]),as.numeric(A[r,]),method ="pearson")[[3]]
    gene_name1=c(gene_name1,g1)
    gene_name2=c(gene_name2,g2)
    cor_r=c(cor_r,c_r)
    pvalue=c(pvalue,p)
  }
}

A_cor<-data.frame(gene_name1,gene_name2,cor_r,pvalue)
head(A_cor)
A_cor.sig <- A_cor[which(A_cor$pvalue<0.01),]
A_cor.sig <- A_cor.sig[which(A_cor.sig$cor_r<0.99999999),]
write.csv(A_cor.sig,"New_A_cor.sig-1219.csv")
View(A_cor.sig)

names<-unique(c(A_cor.sig$gene_name1,A_cor.sig$gene_name2))
mydataQTL2.ID<-mydata3.GO$mydataQTL2_ID
nodes<- filter(mydata3.GO, mydataQTL2.ID %in% names)[,c(2:1)]

colnames(nodes)<-c("point","cluster")
edges<-A_cor.sig;
edges[which(A_cor.sig$cor_r<0),4]<-'Negative'
edges[which(A_cor.sig$cor_r>=0),4]<-'Positive'
edges[,3]<-abs(edges[,3])
colnames(edges)<- c("from","to","width","correlation") 

#install.packages("tidygraph")
#install.packages("ggraph")
library(ggraph)
library(tidygraph)
library(ggplot2)
graph <- tbl_graph(nodes = nodes, edges = edges, directed = F) 
#png("Network.png", width=1000, height=1000, res=150)
pdf("new_stomata_Network12-19.pdf",10,10)
ggraph(graph, layout = 'kk', circular = F) +
  geom_edge_fan(aes(color = correlation, width = width),strength=0.1) + 
  scale_edge_width(range = c(0.2,1)) + 
  scale_edge_color_manual(values = c('#FEAD60','#6F80BE')) +
  geom_node_point(aes(fill=cluster),shape=21,size=5) + 
  scale_fill_manual(values = c(
    "#FA6C4C",
    "#26C6BB",
    "#9D94FD",
    "#FFA025",
    "#9D94FD",
    "#E4D108",
    "#26C6BB",
    "#527F9E",
    "#998449",
    "#82756F")) + 
  geom_node_text(aes(label=point),size=2)+
 
  theme_graph(base_family = "sans") 
dev.off()





