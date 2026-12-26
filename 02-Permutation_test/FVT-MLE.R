#----------------------MLE-----------------------------------#
##------------LL0------------##
h0_cal<-function(y){
  # y = cur_y
  miu0 <- mean(y)
  sigma0 <- sqrt(sum((y-miu0)^2)/length(y))
  LL0<-sum(dnorm(y,miu0,sigma0,log=TRUE))
  return(LL0)
}



##----------LL1--------------##
cal12 <- function(y,snp){
  #y <- cur_y; snp <- cur_snp
  id1 <- which(snp==1)
  id2 <- which(snp==2)
  pheno1 <- y[id1]
  pheno2 <- y[id2]
  miu1 <- mean(pheno1);miu2 <- mean(pheno2)
  sigma2 <- (sum((pheno2 - miu2)^2)+sum((pheno1 - miu1)^2))/(length(pheno2)+length(pheno1))
  logfy2 <- dnorm(pheno2, miu2, sqrt(sigma2), log=TRUE)
  logfy1 <- dnorm(pheno1, miu1, sqrt(sigma2), log=TRUE)
  LL12 <- sum(logfy2)+sum(logfy1)
  return(LL12)
}



cal012 <- function(y,snp){
  id0 <- which(snp==0)
  id1 <- which(snp==1)
  id2 <- which(snp==2)
  pheno0 <- y[id0]
  pheno1 <- y[id1]
  pheno2 <- y[id2]
  miu0 <- mean(pheno0)
  miu1 <- mean(pheno1)
  miu2 <- mean(pheno2)
  sigma2 <-(sum((pheno0 - miu0)^2)+sum((pheno1 - miu1)^2)+sum((pheno2 - miu2)^2))/(length(pheno0)+length(pheno1)+length(pheno2))
  logfy0 <- dnorm(pheno0, miu0, sqrt(sigma2), log=TRUE)
  logfy1 <- dnorm(pheno1, miu1, sqrt(sigma2), log=TRUE)
  logfy2 <- dnorm(pheno2, miu2, sqrt(sigma2), log=TRUE)
  LL012 <- sum(logfy0)+sum(logfy1)+sum(logfy2)
  return(LL012)
}

MLE <- function(dat,interval,static_phe,verbose=TRUE){
  #dat<-data;static_phe<-11;interval<-c(1,100)
  m <- dim(dat$markerf)[1]#snp number
  #nT <- dat$Times# time point
  geno_table <- dat$markerf
  y <- as.matrix(dat$pf1[,static_phe])
  n1 <- interval[1]
  n2 <- interval[2]
  if(n2 >m){n2 <- m}
  
  r.p <- matrix(NA,nrow=length(c(n1:n2)),5)
  if (verbose) cat("Execute the hypothesis test: ","\n") 
  for(k in n1:n2){
    #k=2
    snp <- as.numeric(geno_table[k,])
    missing <- which(snp==-9)
    if(length(missing) > 0)
    {
      cur_snp <- snp[-(missing)]
      cur_y <- y[ -(missing), ]
    }else{
      cur_snp <- snp
      cur_y <- y
    }
    
    kongzhi <- which(is.na(cur_y))
    if(length(kongzhi) > 0)
    {
      re_cur_snp <- cur_snp[-(kongzhi)]
      re_cur_y <- cur_y[-(kongzhi)]
    }else{
      re_cur_snp <- cur_snp
      re_cur_y <- cur_y
    }
    
    ret.h0<-h0_cal(re_cur_y)
    #snp分为012组
    s.index <- snp.index(re_cur_snp)
    #testcross
    if(length(s.index)==2){ret.h1 <- cal12(re_cur_y,re_cur_snp)}
    #intercross
    if(length(s.index)==3){ret.h1 <- cal012(re_cur_y,re_cur_snp)}
    
    if(is.null(ret.h0)){
      r.p[k,1] <- NA
    }else{

      lr2 <- 2*(ret.h1 - ret.h0)
   
      df <- length(unique(re_cur_snp))-1
      pv <- pchisq(lr2, df, lower.tail=FALSE)
      logpv <- -log(pv)
      
      tmp.res <- c(logp =logpv,
                   p = pv,
                   LR = lr2, 
                   H1 = ret.h1, 
                   H0 = ret.h0)
      r.p[(k-(n1-1)),1:length(tmp.res)] <- tmp.res
    }
    if (verbose) cat("snp=", k, tmp.res, "\n") 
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

