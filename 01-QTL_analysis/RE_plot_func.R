theme_zg <- function(..., bg='white'){
  require(grid)
  theme_classic(...,base_family="serif") +
    theme(rect=element_rect(fill=bg),
          plot.margin=unit(c(0.5,0.5,0.5,0.5), 'lines'),
          panel.background=element_rect(fill='transparent', color='black'),
          panel.border=element_rect(fill='transparent', color='transparent'),
          panel.grid=element_blank(),
          plot.title=element_text(size=25,vjust=1),
          axis.title = element_text(color='black',size=20),
          axis.title.x = element_text(vjust=0),
          axis.title.y = element_text(vjust=1.5),
          axis.ticks.length = unit(-0.4,"lines"),
          axis.text.x=element_text(vjust=-1.5,size=14),#margin(t = 0, r = 0, b = 0, l = 0, unit = "pt")
          axis.text.y=element_text(angle = 90,hjust=0.5,size=14,vjust=2.5),
          axis.ticks = element_line(color='black'),
          legend.position='none',
          legend.title=element_blank(),
          legend.key=element_rect(fill='transparent', color='transparent'),
          strip.background=element_rect(fill='transparent', color='transparent'),
          strip.text=element_text(color='white',vjust=-1.8,hjust=0.06,size=12))
  
}

multiplot <- function(..., plotlist=NULL, file, cols=1, layout=NULL) {
  require(grid)
  
  # Make a list from the ... arguments and plotlist
  plots <- c(list(...), plotlist)
  
  numPlots = length(plots)
  
  # If layout is NULL, then use 'cols' to determine layout
  if (is.null(layout)) {
    # Make the panel
    # ncol: Number of columns of plots
    # nrow: Number of rows needed, calculated from # of cols
    layout <- matrix(seq(1, cols * ceiling(numPlots/cols)),
                     ncol = cols, nrow = ceiling(numPlots/cols))
  }
  
  if (numPlots==1) {
    print(plots[[1]])
    
  } else {
    # Set up the page
    grid.newpage()
    pushViewport(viewport(layout = grid.layout(nrow(layout), ncol(layout))))
    
    # Make each plot, in the correct location
    for (i in 1:numPlots) {
      # Get the i,j matrix positions of the regions that contain this subplot
      matchidx <- as.data.frame(which(layout == i, arr.ind = TRUE))
      
      if(inherits(plots[[i]], "gg")) {
        
        print(plots[[i]], vp = viewport(layout.pos.row = matchidx$row,
                                        layout.pos.col = matchidx$col))
        
      } else if(inherits(plots[[i]], "gtable")) {
        
        pushViewport(viewport(layout.pos.row = matchidx$row, 
                              layout.pos.col = matchidx$col))
        grid.draw(plots[[i]])
        upViewport()
      }
    }
  }
}

############################################################################################
man.plot <- function(dat_st,LR,LRname,threshold1,threshold2){
  #dat_st<-data; LR<-result_MLE[[12]][,1]; threshold1<-20; threshold2<-20
  # data,result_MLE[[i]][,1],filename,20,20
  #dat_st<-data;LR<-result_ANOVA[[12]][,1];filename <- "test0623.pdf" ;threshold1<-log_threshold0.05;threshold2<-log_threshold0.01
  library(ggplot2)
  #geno <- data$markerf
  geno <- dat_st$markerf
  n <- dim(geno)[1]
  ng <- c()
  for(ii in 1:n){
    if(length(which(geno[ii,]==-9))==0){ng <- c(ng,length(table(geno[ii,])))}else{
      ng <- c(ng,length(table(geno[ii,-which(geno[ii,]==-9)])))}
  }
  #snpinfo <- as.matrix(data$marker.info)
  snpinfo <- as.matrix(dat_st$marker.info)
  
  scaffoldsum <- length(table(as.character(snpinfo[,4])))
  scaffoldc <- paste("lg",1:scaffoldsum,sep="")
  
  
  lp.adj <-LR
  info <- cbind(as.numeric(snpinfo[,4]),as.numeric(snpinfo[,3]),as.numeric(lp.adj))
  
  for (i in 1:scaffoldsum){ 
    ndx <- which(info[, 1]==i)
    lstMrk <- max(info[ndx, 2])
    if (i < scaffoldsum) ndx2 <-which(info[, 1]==i+1)
    if (i < scaffoldsum) info[ndx2, 2] <- info[ndx2, 2] + lstMrk
  }
  
  bpMidVec <- vector(length=scaffoldsum)
  
  for (i in 1:scaffoldsum){
    ndx <- which(info[,1]==i)
    posSub <- info[ndx, 2]
    bpMidVec[i] <- ((max(posSub) - min(posSub))/2) + min(posSub)
  }
  
  sigsnp1 <- info
  colnames(sigsnp1) <- c("lg","cm","lr")
  rownames(sigsnp1) <- NULL
  sigsnp1 <- as.data.frame(sigsnp1)
  #sigsnp1[,3]<--log(p.adjust(exp(-sigsnp1[,3])))
  #cat(sigsnp1[,3])
  sigsnp2 <- sigsnp1
  sigsnp3 <- sigsnp1
  sigsnp2[which(ng==3),3]<- NA##intercross
  sigsnp3[which(ng==2),3]<- NA
  #p2<- exp(-sigsnp2[,3])
  #p3<- exp(-sigsnp3[,3])
  npoint2<-which(sigsnp2[,3]>0)
  npoint3<-which(sigsnp3[,3]>0)
  
  p1 <- ggplot(sigsnp2)
  p1 <- p1 + geom_point(data=sigsnp2,aes(x=cm, y=lr,colour=as.factor(lg)),size=1.5,alpha=0.7) + theme_zg() 
  p1 <- p1 + scale_x_continuous(breaks=c(bpMidVec),labels=c(1:20))
  p1 <- p1 + scale_color_manual(values=rep(c("#1F77B4B2","#FF7F0EB2"), 100))
  p1 <- p1 + scale_y_continuous(limits=c(0,max(LR)*1.03),breaks=seq(0,ceiling(max(LR)*1.03),length.out = 5),labels=seq(0,ceiling(max(LR)*1.03),length.out = 5))
  p1 <- p1 + xlab("LG") + ylab("LR") +theme_zg()
  #p1<-p1+geom_hline(yintercept=threshold1, colour='#008B00',size=1, linetype=2)
  p1 <- p1 + geom_hline(yintercept=threshold1, colour='#1F77B4B2',linewidth=1, linetype=2)
  p1 <- p1 + geom_hline(yintercept=threshold2, colour='#FF7F0EB2',linewidth=1, linetype=2)
  

    
  p2 <- ggplot(sigsnp3)
  p2 <- p2 + geom_point(data=sigsnp3,aes(x=cm, y=lr,colour=as.factor(lg)),size=1.5,alpha=0.7) +theme_zg() 
  p2 <- p2 + scale_x_continuous(breaks=c(bpMidVec),labels=c(1:20))
  p2 <- p2 + scale_color_manual(values=rep(c("#1F77B4B2","#FF7F0EB2"), 100))
  p2 <- p2 + scale_y_continuous(limits=c(0,max(LR)*1.03),breaks=seq(0,ceiling(max(LR)*1.03),length.out = 5),labels=seq(0,ceiling(max(LR)*1.03),length.out = 5))
  p2 <- p2 + xlab("LG") + ylab("LR") +theme_zg()
  #p2<-p2+geom_hline(yintercept=threshold1, colour='#008B00',size=1, linetype=2)
  p2 <- p2 + geom_hline(yintercept=threshold1, colour="#1F77B4B2",linewidth=1, linetype=2)
  p2 <- p2 + geom_hline(yintercept=threshold2, colour="#FF7F0EB2",linewidth=1, linetype=2)

  plist<-list();plist[[1]]<-p1;plist[[2]]<-p2
  
  pdf(LRname,height=5,width=16)
  multiplot(plotlist=plist,cols=2)
  dev.off()
}
