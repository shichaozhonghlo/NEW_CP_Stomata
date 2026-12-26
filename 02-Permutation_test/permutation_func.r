
permu <- function(dat,interval,static_phe,n_perm=1000L){
  trait <- if (is.character(static_phe)) static_phe else colnames(dat$pf1)[static_phe]
  y <- dat$pf1[,static_phe]
  valid <- which(is.finite(y))
  if (any(is.infinite(y)) || length(valid)<2L || length(unique(y[valid]))<2L) {
    stop("error：", trait)
  }
  if (length(n_perm)!=1L || !is.finite(n_perm) || n_perm<1L || n_perm!=floor(n_perm)) {
    stop("error")
  }
  if (length(interval)!=2L || any(!is.finite(interval)) || any(interval!=floor(interval)) ||
      interval[1]<1L || interval[1]>interval[2] || interval[2]>nrow(dat$markerf)) {
    stop("error")
  }
  geno <- dat$markerf[seq.int(interval[1],interval[2]),valid,drop=FALSE]
  if (anyNA(geno) || !all(geno %in% c(-9,0,1,2))) stop("error：", trait)
  n <- nrow(geno)
  ng <- c()
  for(ii in 1:n){
    if(length(which(geno[ii,]==-9))>0){ 
      ng <- c(ng,length(table(geno[ii,-which(geno[ii,]==-9)])))}
    else{
      ng <- c(ng,length(table(geno[ii,])))
    }
  }
  
  if (any(!ng %in% c(2L,3L))) stop("error：", trait)
  test_index <- which(ng==2L)
  inter_index <- which(ng==3L)
  per_LR <- rep(NA_real_,n_perm)
  testcross_per_LR <- rep(NA_real_,n_perm)
  intercross_per_LR <- rep(NA_real_,n_perm)
  
  for (i in seq_len(n_perm)){
    if (i==1L || i%%50L==0L || i==n_perm) cat("threshold_time:", i, "/", n_perm, "\n")
    dat0 <- dat
    new_index <- sample.int(length(valid))
    dat0$pf1[valid,static_phe] <- y[valid[new_index]]
    
    out <- tryCatch(MLE(dat0,interval,static_phe,verbose=FALSE), error=function(e) {
      stop("性状 ", trait, " 第", i, "error：", conditionMessage(e), call.=FALSE)
    })
    lr <- out[,3]
    if (length(lr)!=n || any(!is.finite(lr))) {
      stop("性状 ", trait, " 第", i, "error")
    }
    per_LR[i] <- max(lr)
    if (length(test_index)) testcross_per_LR[i] <- max(lr[test_index])
    if (length(inter_index)) intercross_per_LR[i] <- max(lr[inter_index])
  }
  
  alpha_main <- c(0.10,0.05,0.01)
  label_main <- c("0.10","0.05","0.01")
  alpha_extra <- c(0.20,0.15,0.075,0.025,0.005)
  label_extra <- c("0.20","0.15","0.075","0.025","0.005")
  get_threshold <- function(values,alpha,labels,prefix) {
    estimate <- if (all(is.na(values))) rep(NA_real_,length(alpha)) else
      quantile(values,probs=1-alpha,type=1,names=FALSE)
    setNames(estimate,paste0(prefix,"threshold",labels))
  }
  tmp.res <- c(get_threshold(per_LR,alpha_main,label_main,""),
               get_threshold(intercross_per_LR,alpha_main,label_main,"inter_"),
               get_threshold(testcross_per_LR,alpha_main,label_main,"test_"),
               get_threshold(per_LR,alpha_extra,label_extra,""),
               get_threshold(intercross_per_LR,alpha_extra,label_extra,"inter_"),
               get_threshold(testcross_per_LR,alpha_extra,label_extra,"test_"))
  
  permlist <- list(
    thred.res=tmp.res,
    inter_sor=sort(intercross_per_LR),
    test_sor=sort(testcross_per_LR),
    per_LR=per_LR,
    intercross_per_LR=intercross_per_LR,
    testcross_per_LR=testcross_per_LR,
    ng=ng,
    n_perm=n_perm
  )
  
  print(tmp.res)  
  return(permlist)
}
