rm(list=ls())
setwd("E:/2025 Work Priorities/12-stomata/02-data")
all_data <- read.table("stomata_data01.txt",header=T)
View(all_data)
###########################################################
sample_name <- unique(all_data[,1])

par_matrix_length <- matrix(0,length(sample_name),7)
par_matrix_width <- matrix(0,length(sample_name),7)
par_matrix_area <- matrix(0,length(sample_name),7)
par_matrix_perimeter <- matrix(0,length(sample_name),7)
par_matrix_l.wratio <- matrix(0,length(sample_name),7)


colnames(par_matrix_length) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_width) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_area) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_perimeter) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_l.wratio) <- c("sample","min","max","mean","variance","sd","cv")

for(i in 1:length(sample_name)){
  # i=1
  sample_data <- all_data[c(which(all_data[,1]==sample_name[i])),]
  
  par_matrix_width[i,] <- c(sample_name[i],min(sample_data[,2]),max(sample_data[,2]),
                            mean(sample_data[,2]),var(sample_data[,2]),
                            sd(sample_data[,2]),sd(sample_data[,2])/mean(sample_data[,2])*100)
  
  par_matrix_length[i,] <- c(sample_name[i],min(sample_data[,3]),max(sample_data[,3]),
                             mean(sample_data[,3]),var(sample_data[,3]),
                             sd(sample_data[,3]),sd(sample_data[,3])/mean(sample_data[,3])*100)
  
  par_matrix_area[i,] <- c(sample_name[i],min(sample_data[,4]),max(sample_data[,4]),
                           mean(sample_data[,4]),var(sample_data[,4]),
                           sd(sample_data[,4]),sd(sample_data[,4])/mean(sample_data[,4])*100)
  
  par_matrix_perimeter[i,] <- c(sample_name[i],min(sample_data[,5]),max(sample_data[,5]),
                                mean(sample_data[,5]),var(sample_data[,5]),
                                sd(sample_data[,5]),sd(sample_data[,5])/mean(sample_data[,5])*100)
  
  par_matrix_l.wratio[i,] <- c(sample_name[i],min(sample_data[,6]),max(sample_data[,6]),
                                mean(sample_data[,6]),var(sample_data[,6]),
                                sd(sample_data[,6]),sd(sample_data[,6])/mean(sample_data[,6])*100)
} 

View(par_matrix_length)
View(par_matrix_width)
View(par_matrix_area)
View(par_matrix_perimeter)
View(par_matrix_l.wratio)

write.csv(par_matrix_length,"stomata_par_matrix_length.csv")
write.csv(par_matrix_width,"stomata_par_matrix_width.csv")
write.csv(par_matrix_area,"stomata_par_matrix_area.csv")
write.csv(par_matrix_perimeter,"stomata_par_matrix_perimeter.csv")
write.csv(par_matrix_l.wratio,"stomata_par_matrix_l.wratio.csv")

par(mfrow=c(2,2))
boxplot(par_matrix_width[,4], main="Boxplot of the mean of Stomata Width", col="lightgreen")
hist(par_matrix_width[,4], main="Histogram of the mean of Stomata Width", xlab="Values", col="lightblue")
plot(density(par_matrix_width[,4]), main="Density Plot of the mean of Stomata Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,4], main="Q-Q Plot of the mean of Stomata Width")
qqline(par_matrix_width[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,5], main="Boxplot of the var of Stomata Width", col="lightgreen")
hist(par_matrix_width[,5], main="Histogram of the var of Stomata Width", xlab="Values", col="lightblue")
plot(density(par_matrix_width[,5]), main="Density Plot of the var of Stomata Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,5], main="Q-Q Plot of the var of Stomata Width")
qqline(par_matrix_width[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,6], main="Boxplot of the sd of Stomata Width", col="lightgreen")
hist(par_matrix_width[,6], main="Histogram of the sd of Stomata Width", xlab="Values", col="lightblue")
plot(density(par_matrix_width[,6]), main="Density Plot of the sd of Stomata Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,6], main="Q-Q Plot of the sd of Stomata Width")
qqline(par_matrix_width[,6], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,7], main="Boxplot of the cv of Stomata Width", col="lightgreen")
hist(par_matrix_width[,7], main="Histogram of the cv of Stomata Width", xlab="Values", col="lightblue")
plot(density(par_matrix_width[,7]), main="Density Plot of the cv of Stomata Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,7], main="Q-Q Plot of the cv of Stomata Width")
qqline(par_matrix_width[,7], col="red", lwd=2)


par(mfrow=c(2,2))
boxplot(par_matrix_length[,4], main="Boxplot of the mean of Stomata Length", col="lightgreen")
hist(par_matrix_length[,4], main="Histogram of the mean of stomata length", xlab="Values", col="lightblue")
plot(density(par_matrix_length[,4]), main="Density Plot of the mean of stomata length", col="blue", lwd=2)
qqnorm(par_matrix_length[,4], main="Q-Q Plot of the mean of stomata length")
qqline(par_matrix_length[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,5], main="Boxplot of the var of Stomata Length", col="lightgreen")
hist(par_matrix_length[,5], main="Histogram of the var of stomata length", xlab="Values", col="lightblue")
plot(density(par_matrix_length[,5]), main="Density Plot of the var of stomata length", col="blue", lwd=2)
qqnorm(par_matrix_length[,5], main="Q-Q Plot of the var of stomata length")
qqline(par_matrix_length[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,6], main="Boxplot of the sd of Stomata Length", col="lightgreen")
hist(par_matrix_length[,6], main="Histogram of the sd of stomata length", xlab="Values", col="lightblue")
plot(density(par_matrix_length[,6]), main="Density Plot of the sd of stomata length", col="blue", lwd=2)
qqnorm(par_matrix_length[,6], main="Q-Q Plot of the sd of stomata length")
qqline(par_matrix_length[,6], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,7], main="Boxplot of the cv of Stomata Length", col="lightgreen")
hist(par_matrix_length[,7], main="Histogram of the cv of stomata length", xlab="Values", col="lightblue")
plot(density(par_matrix_length[,7]), main="Density Plot of the cv of stomata length", col="blue", lwd=2)
qqnorm(par_matrix_length[,7], main="Q-Q Plot of the cv of stomata length")
qqline(par_matrix_length[,7], col="red", lwd=2)


par(mfrow=c(2,2))
boxplot(par_matrix_area[,4], main="Boxplot of the mean of Stomata Area", col="lightgreen")
hist(par_matrix_area[,4], main="Histogram of the mean of Stomata Area", xlab="Values", col="lightblue")
plot(density(par_matrix_area[,4]), main="Density Plot of the mean of Stomata Area", col="blue", lwd=2)
qqnorm(par_matrix_area[,4], main="Q-Q Plot of the mean of Stomata Area")
qqline(par_matrix_area[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,5], main="Boxplot of the var of Stomata Area", col="lightgreen")
hist(par_matrix_area[,5], main="Histogram of the var of Stomata Area", xlab="Values", col="lightblue")
plot(density(par_matrix_area[,5]), main="Density Plot of the var of Stomata Area", col="blue", lwd=2)
qqnorm(par_matrix_area[,5], main="Q-Q Plot of the var of Stomata Area")
qqline(par_matrix_area[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,6], main="Boxplot of the sd of Stomata Area", col="lightgreen")
hist(par_matrix_area[,6], main="Histogram of the sd of Stomata Area", xlab="Values", col="lightblue")
plot(density(par_matrix_area[,6]), main="Density Plot of the sd of Stomata Area", col="blue", lwd=2)
qqnorm(par_matrix_area[,6], main="Q-Q Plot of the sd of Stomata Area")
qqline(par_matrix_area[,6], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,7], main="Boxplot of the cv of Stomata Area", col="lightgreen")
hist(par_matrix_area[,7], main="Histogram of the cv of Stomata Area", xlab="Values", col="lightblue")
plot(density(par_matrix_area[,7]), main="Density Plot of the cv of Stomata Area", col="blue", lwd=2)
qqnorm(par_matrix_area[,7], main="Q-Q Plot of the cv of Stomata Area")
qqline(par_matrix_area[,7], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,4], main="Boxplot of the mean of Stomata Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,4], main="Histogram of the mean of Stomata Perimeter", xlab="Values", col="lightblue")
plot(density(par_matrix_perimeter[,4]), main="Density Plot of the mean of Stomata Perimeter", col="blue", lwd=2)
qqnorm(par_matrix_perimeter[,4], main="Q-Q Plot of the mean of Stomata Perimeter")
qqline(par_matrix_perimeter[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,5], main="Boxplot of the var of Stomata Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,5], main="Histogram of the var of Stomata Perimeter", xlab="Values", col="lightblue")
plot(density(par_matrix_perimeter[,5]), main="Density Plot of the var of Stomata Perimeter", col="blue", lwd=2)
qqnorm(par_matrix_perimeter[,5], main="Q-Q Plot of the var of Stomata Perimeter")
qqline(par_matrix_perimeter[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,6], main="Boxplot of the sd of Stomata Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,6], main="Histogram of the sd of Stomata Perimeter", xlab="Values", col="lightblue")
plot(density(par_matrix_perimeter[,6]), main="Density Plot of the sd of Stomata Perimeter", col="blue", lwd=2)
qqnorm(par_matrix_perimeter[,6], main="Q-Q Plot of the sd of Stomata Perimeter")
qqline(par_matrix_perimeter[,6], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,7], main="Boxplot of the cv of Stomata Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,7], main="Histogram of the cv of Stomata Perimeter", xlab="Values", col="lightblue")
plot(density(par_matrix_perimeter[,7]), main="Density Plot of the cv of Stomata Perimeter", col="blue", lwd=2)
qqnorm(par_matrix_perimeter[,7], main="Q-Q Plot of the cv of Stomata Perimeter")
qqline(par_matrix_perimeter[,7], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,4], main="Boxplot of the mean of Stomata l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,4], main="Histogram of the mean of Stomata l.wratio", xlab="Values", col="lightblue")
plot(density(par_matrix_l.wratio[,4]), main="Density Plot of the mean of Stomata l.wratio", col="blue", lwd=2)
qqnorm(par_matrix_l.wratio[,4], main="Q-Q Plot of the mean of Stomata l.wratio")
qqline(par_matrix_l.wratio[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,5], main="Boxplot of the var of Stomata l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,5], main="Histogram of the var of Stomata l.wratio", xlab="Values", col="lightblue")
plot(density(par_matrix_l.wratio[,5]), main="Density Plot of the var of Stomata l.wratio", col="blue", lwd=2)
qqnorm(par_matrix_l.wratio[,5], main="Q-Q Plot of the var of Stomata l.wratio")
qqline(par_matrix_l.wratio[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,6], main="Boxplot of the sd of Stomata l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,6], main="Histogram of the sd of Stomata l.wratio", xlab="Values", col="lightblue")
plot(density(par_matrix_l.wratio[,6]), main="Density Plot of the sd of Stomata l.wratio", col="blue", lwd=2)
qqnorm(par_matrix_l.wratio[,6], main="Q-Q Plot of the sd of Stomata l.wratio")
qqline(par_matrix_l.wratio[,6], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,7], main="Boxplot of the cv of Stomata l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,7], main="Histogram of the cv of Stomata l.wratio", xlab="Values", col="lightblue")
plot(density(par_matrix_l.wratio[,7]), main="Density Plot of the cv of Stomata l.wratio", col="blue", lwd=2)
qqnorm(par_matrix_l.wratio[,7], main="Q-Q Plot of the cv of Stomata l.wratio")
qqline(par_matrix_l.wratio[,7], col="red", lwd=2)

########################################################################################################################
########################################################################################################################

rm(list=ls())
setwd("E:/2025 Work Priorities/12-stomata/02-data")
all_data <- read.table("pore_data01.txt",header=T)
View(all_data)


summary(all_data$width.μm.)

par(mfrow=c(2,2))
boxplot(all_data$width.μm., main="Boxplot of Variable 1", col="lightgreen")
hist(all_data$width.μm., main="Histogram of Variable 1", xlab="Values", col="lightblue")
plot(density(all_data$width.μm.), main="Density Plot of Variable 1", col="blue", lwd=2)
qqnorm(all_data$width.μm., main="Q-Q Plot of Variable 1")
qqline(all_data$width.μm., col="red", lwd=2)

shapiro_result <- shapiro.test(all_data$width.μm.)
shapiro_result

###########################################################
sample_name <- unique(all_data[,1])

par_matrix_length <- matrix(0,length(sample_name),7)
par_matrix_width <- matrix(0,length(sample_name),7)
par_matrix_area <- matrix(0,length(sample_name),7)
par_matrix_perimeter <- matrix(0,length(sample_name),7)
par_matrix_l.wratio <- matrix(0,length(sample_name),7)

colnames(par_matrix_length) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_width) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_area) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_perimeter) <- c("sample","min","max","mean","variance","sd","cv")
colnames(par_matrix_l.wratio) <- c("sample","min","max","mean","variance","sd","cv")


for(i in 1:length(sample_name)){
  # i=1
  sample_data <- all_data[c(which(all_data[,1]==sample_name[i])),]
  
  par_matrix_width[i,] <- c(sample_name[i],min(sample_data[,2]),max(sample_data[,2]),
                            mean(sample_data[,2]),var(sample_data[,2]),
                            sd(sample_data[,2]),sd(sample_data[,2])/mean(sample_data[,2])*100)
  
  par_matrix_length[i,] <- c(sample_name[i],min(sample_data[,3]),max(sample_data[,3]),
                             mean(sample_data[,3]),var(sample_data[,3]),
                             sd(sample_data[,3]),sd(sample_data[,3])/mean(sample_data[,3])*100)
  
  par_matrix_area[i,] <- c(sample_name[i],min(sample_data[,4]),max(sample_data[,4]),
                           mean(sample_data[,4]),var(sample_data[,4]),
                           sd(sample_data[,4]),sd(sample_data[,4])/mean(sample_data[,4])*100)
  
  par_matrix_perimeter[i,] <- c(sample_name[i],min(sample_data[,5]),max(sample_data[,5]),
                                mean(sample_data[,5]),var(sample_data[,5]),
                                sd(sample_data[,5]),sd(sample_data[,5])/mean(sample_data[,5])*100)

  par_matrix_l.wratio[i,] <- c(sample_name[i],min(sample_data[,6]),max(sample_data[,6]),
                                mean(sample_data[,6]),var(sample_data[,6]),
                                sd(sample_data[,6]),sd(sample_data[,6])/mean(sample_data[,6])*100)
} 

View(par_matrix_length)
View(par_matrix_width)
View(par_matrix_area)
View(par_matrix_perimeter)
View(par_matrix_l.wratio)

par_matrix_width[11,5] <- NA
par_matrix_width[11,6] <- NA
par_matrix_width[11,7] <- NA 

par_matrix_area[11,5] <- NA
par_matrix_area[11,6] <- NA
par_matrix_area[11,7] <- NA 

write.csv(par_matrix_length,"pore_par_matrix_length.csv")
write.csv(par_matrix_width,"pore_par_matrix_width.csv")
write.csv(par_matrix_area,"pore_par_matrix_area.csv")
write.csv(par_matrix_perimeter,"pore_par_matrix_perimeter.csv")
write.csv(par_matrix_l.wratio,"pore_par_matrix_l.wratio.csv")

par(mfrow=c(2,2))
boxplot(par_matrix_width[,4], main="Boxplot of the mean of Pore Width", col="lightgreen")
hist(par_matrix_width[,4], main="Histogram of the mean of Pore Width", xlab="Values", col="lightblue")
plot(density(par_matrix_width[,4]), main="Density Plot of the mean of Pore Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,4], main="Q-Q Plot of the mean of Pore Width")
qqline(par_matrix_width[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,5], main="Boxplot of the var of Pore Width", col="lightgreen")
hist(par_matrix_width[,5], main="Histogram of the var of Pore Width", xlab="Values", col="lightblue")
clean_data <- na.omit(par_matrix_width[,5])
plot(density(clean_data), main="Density Plot of the var of Pore Width", col="blue", lwd=2)
qqnorm(par_matrix_width[,5], main="Q-Q Plot of the var of Pore Width")
qqline(par_matrix_width[,5], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,6], main="Boxplot of the sd of Pore Width", col="lightgreen")
hist(par_matrix_width[,6], main="Histogram of the sd of Pore Width", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_width[,6])
plot(density(clean_data), main="Density Plot of the sd of Pore Width", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the sd of Pore Width")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_width[,7], main="Boxplot of the cv of Pore Width", col="lightgreen")
hist(par_matrix_width[,7], main="Histogram of the cv of Pore Width", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_width[,7])
plot(density(clean_data), main="Density Plot of the cv of Pore Width", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the cv of Pore Width")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,4], main="Boxplot of the mean of Pore Length", col="lightgreen")
hist(par_matrix_length[,4], main="Histogram of the mean of Pore length", xlab="Values", col="lightblue")
plot(density(par_matrix_length[,4]), main="Density Plot of the mean of Pore length", col="blue", lwd=2)
qqnorm(par_matrix_length[,4], main="Q-Q Plot of the mean of Pore length")
qqline(par_matrix_length[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,5], main="Boxplot of the var of Pore Length", col="lightgreen")
hist(par_matrix_length[,5], main="Histogram of the var of Pore length", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_length[,5])
plot(density(clean_data), main="Density Plot of the var of Pore length", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the var of Pore length")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,6], main="Boxplot of the sd of Pore Length", col="lightgreen")
hist(par_matrix_length[,6], main="Histogram of the sd of Pore length", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_length[,6])
plot(density(clean_data), main="Density Plot of the sd of Pore length", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the sd of Pore length")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_length[,7], main="Boxplot of the cv of Pore Length", col="lightgreen")
hist(par_matrix_length[,7], main="Histogram of the cv of Pore length", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_length[,7])
plot(density(clean_data), main="Density Plot of the cv of Pore length", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the cv of Pore length")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,4], main="Boxplot of the mean of Pore Area", col="lightgreen")
hist(par_matrix_area[,4], main="Histogram of the mean of Pore Area", xlab="Values", col="lightblue")
plot(density(par_matrix_area[,4]), main="Density Plot of the mean of Pore Area", col="blue", lwd=2)
qqnorm(par_matrix_area[,4], main="Q-Q Plot of the mean of Pore Area")
qqline(par_matrix_area[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,5], main="Boxplot of the var of Pore Area", col="lightgreen")
hist(par_matrix_area[,5], main="Histogram of the var of Pore Area", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_area[,5])
plot(density(clean_data), main="Density Plot of the var of Pore Area", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the var of Pore Area")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,6], main="Boxplot of the sd of Pore Area", col="lightgreen")
hist(par_matrix_area[,6], main="Histogram of the sd of Pore Area", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_area[,6])
plot(density(clean_data), main="Density Plot of the sd of Pore Area", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the sd of Pore Area")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_area[,7], main="Boxplot of the cv of Pore Area", col="lightgreen")
hist(par_matrix_area[,7], main="Histogram of the cv of Pore Area", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_area[,7])
plot(density(clean_data), main="Density Plot of the cv of Pore Area", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the cv of Pore Area")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,4], main="Boxplot of the mean of Pore Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,4], main="Histogram of the mean of Pore Perimeter", xlab="Values", col="lightblue")
plot(density(par_matrix_perimeter[,4]), main="Density Plot of the mean of Pore Perimeter", col="blue", lwd=2)
qqnorm(par_matrix_perimeter[,4], main="Q-Q Plot of the mean of Pore Perimeter")
qqline(par_matrix_perimeter[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,5], main="Boxplot of the var of Pore Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,5], main="Histogram of the var of Pore Perimeter", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_perimeter[,5])
plot(density(clean_data), main="Density Plot of the var of Pore Perimeter", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the var of Pore Perimeter")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,6], main="Boxplot of the sd of Pore Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,6], main="Histogram of the sd of Pore Perimeter", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_perimeter[,6])
plot(density(clean_data), main="Density Plot of the sd of Pore Perimeter", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the sd of Pore Perimeter")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_perimeter[,7], main="Boxplot of the cv of Pore Perimeter", col="lightgreen")
hist(par_matrix_perimeter[,7], main="Histogram of the cv of Pore Perimeter", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_perimeter[,7])
plot(density(clean_data), main="Density Plot of the cv of Pore Perimeter", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the cv of Pore Perimeter")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,4], main="Boxplot of the mean of l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,4], main="Histogram of the mean of l.wratio", xlab="Values", col="lightblue")
plot(density(par_matrix_l.wratio[,4]), main="Density Plot of the mean of l.wratio", col="blue", lwd=2)
qqnorm(par_matrix_l.wratio[,4], main="Q-Q Plot of the mean of l.wratio")
qqline(par_matrix_l.wratio[,4], col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,5], main="Boxplot of the var of l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,5], main="Histogram of the var of l.wratio", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_l.wratio[,5])
plot(density(clean_data), main="Density Plot of the var of l.wratio", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the var of l.wratio")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,6], main="Boxplot of the sd of l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,6], main="Histogram of the sd of l.wratio", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_l.wratio[,6])
plot(density(clean_data), main="Density Plot of the sd of l.wratio", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the sd of l.wratio")
qqline(clean_data, col="red", lwd=2)

par(mfrow=c(2,2))
boxplot(par_matrix_l.wratio[,7], main="Boxplot of the cv of l.wratio", col="lightgreen")
hist(par_matrix_l.wratio[,7], main="Histogram of the cv of l.wratio", xlab="Values", col="lightblue")

clean_data <- na.omit(par_matrix_l.wratio[,7])
plot(density(clean_data), main="Density Plot of the cv of l.wratio", col="blue", lwd=2)
qqnorm(clean_data, main="Q-Q Plot of the cv of l.wratio")
qqline(clean_data, col="red", lwd=2)

