data.load <- function(pheno1,geno){
  #pheno1 <- "E:/2025 Work Priorities/12-stomata/02-data/05-QTLs/stomata_traits.csv"
  #geno <- "E:/2025 Work Priorities/12-stomata/02-data/05-QTLs/genotype_new.csv"

  dat<-list(
    #Times = NULL,
    marker.info  = NULL,
    pf1 = NULL,
    sample_name  = NULL,
    markerf = NULL,
    sample_N = 0)
  
  ph1 <- read.csv(pheno1)
  #times<-c(701,728,755,790,819,847,878)
  #dat$Times<-times

  geno1 <-  read.csv(geno)
  marker.info <- geno1[,1:5]
  dat$marker.info <- marker.info
  marker <- geno1[,-c(1:5)]

  tot_name <- paste("X",ph1[,1],sep="")
  mname <- colnames(marker)
  tot_rr <- intersect(tot_name,mname)
  index1 <- c();
  
  for(i in 1:length(tot_rr)){
    index1 <-c(index1,which(tot_name==tot_rr[i]))
  }
  ph1_2 <- ph1[index1,] 
  
  dat$pf1 <- ph1_2[,-1]
  dat$sample_name<- ph1_2[,1]
  
  index2 <- c()
  for(i in 1:length(tot_rr)){
    index2 <-c(index2,which(mname==tot_rr[i]));
  }
  markerf <- as.matrix(marker[,index2])

  markerf[which( markerf=="--")] <- -9;
  markerf[which( markerf=="hh")] <- 2;
  markerf[which( markerf=="hk")] <- 1;
  markerf[which( markerf=="kk")] <- 0;
  markerf[which( markerf=="ll")] <- 2;
  markerf[which( markerf=="lm")] <- 1;
  markerf[which( markerf=="nn")] <- 2;
  markerf[which( markerf=="np")] <- 1;
  dat$markerf<-markerf;
  dat$sample_N<-dim(dat$pf1)[1]
  return(dat)}