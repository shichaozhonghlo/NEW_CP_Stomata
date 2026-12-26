###################################################################
###################################################################
###############-------ANOVA-------#############
logP_cal<-function(y,snp){
  #y=cur_y; snp=cur_snp
  y<-y 
  x<-snp
  z.aov<-aov(y~x) 
  sum<-summary(z.aov) 
  class(unlist(sum)) 
  p1=unlist(sum)["Pr(>F)1"] 
  lp<--1*log(p1)#-logP
  return(lp)
}


ANOVA <- function(dat,interval,static_phe){
  #dat<-data;static_phe<-12;interval<-c(1,10)
  m <- dim(dat$markerf)[1]#snp number
  #nT <- dat$Times# time point
  geno_table <- dat$markerf
  y <- as.matrix(dat$pf1[,static_phe])
  n1 <- interval[1]
  n2 <- interval[2]
  if(n2 >m){n2 <- m}
  
  r.p <- matrix(NA,nrow=length(c(n1:n2)),5)
  cat("Execute the hypothesis test: ","\n")
  for(k in n1:n2){
    #k=2
    snp <- as.numeric(geno_table[k,])
    missing <- which(snp==-9)
    if (length(missing) > 0)
    {
      cur_snp <- snp[-(missing)]
      cur_y <- y[-(missing),]
    }else{
      cur_snp <- snp
      cur_y <- y
    }
    
    #ret.h0<-h0_cal(cur_y)
    logpv <- logP_cal(cur_y,cur_snp)
    
    tmp.res <- c(logp =logpv);
    r.p[(k-(n1-1)),1:length(tmp.res)] <- tmp.res
    cat("snp=", k, tmp.res, "\n")
  }
  return(r.p)
}


snp.index <- function(snp){
  snp.select <- list()
  snp.type <- as.numeric(names(table(snp)))
  if(min(snp.type)==0){
    snp.select[[1]] <- which(snp==0)
    snp.select[[2]] <- which(snp==1)
    snp.select[[3]] <- which(snp==2)
  }else{
    snp.select[[1]] <- which(snp==1)
    snp.select[[2]] <- which(snp==2)
  }
  return(snp.select)
}

