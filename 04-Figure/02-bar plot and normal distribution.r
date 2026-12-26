rm(list=ls())
library(ggplot2)
set.seed(123)
non_normal_data <- rexp(60, rate=1)
normal_data <- rnorm(60)

hist(non_normal_data, main="Histogram of Non-Normal Data", xlab="Value")
qqnorm(non_normal_data)

shapiro_test <- shapiro.test(non_normal_data)
print(shapiro_test)

normal_data <- rnorm(60)
hist(normal_data)
qqnorm(normal_data)
qqline(normal_data)

shapiro_test_new <- shapiro.test(normal_data)
print(shapiro_test_new)

library(ggplot2)
library(gridExtra)

set.seed(123)
df_long02 <- data.frame(
  Phenotype = rep(c("Type1","Type2","Type3","Type4"),each=60),
  Value=c(rnorm(180),rexp(60,rate=1)),
  group=rep(paste0("Group",1:20),length.out=240)
)
View(df_long02)
head(df_long02)

shapiro_annotation <- function(data, phenotype){
  
  # data <- df_long02; phenotype <- phenotype
  test <- shapiro.test(data$Value[data$Phenotype == phenotype])
  p_value <- test$p.value
  normality <- ifelse(p_value > 0.05, "Yes", "No")
  paste0("Normal:", normality, "\nP-value: ", round(p_value,4))
}

annotations <- data.frame(
  Phenotype = unique(df_long02$Phenotype),
  label = sapply(unique(df_long02$Phenotype), function(phenotype) shapiro_annotation(df_long02, phenotype)),
  x =  0, y = 0.75, hjust = 1.1, vjust = 1.5
)

annotations

p <- ggplot(df_long, aes(x = Value, fill = Phenotype, color = Phenotype)) +
  geom_histogram(aes(y = ..density..), position = "identity", alpha=0.5, bins=30)+
  geom_density(alpha = 0.7)+
  theme_bw()

p <- ggplot(df_long, aes(x = Value, fill = Phenotype, color = Phenotype)) +
  geom_histogram(aes(y = ..density..), position = "identity", alpha = 0.5, bins = 30) +
  geom_density(alpha = 0.7) +
  stat_function(fun = dnorm, args = list(mean = mean(df_long$Value), sd = sd(df_long$Value)),
                color = "black", linetype = "dashed", size = 1) +
  facet_wrap(~ Phenotype, scales = "free_x")+
  theme_bw()+
  xlim(-5,5)+
  labs(title = "Frequency Distribution and Normal Fit of Phenotypes",
       x = "Value",
       y = "Density") +
  theme(legend.position = "none") +
  geom_text(data =annotations, aes(x =x, y= y, label = label),
            inherit.aes = FALSE, size = 3, color = "black")


################################################################################
################################################################################
rm(list=ls())
setwd("E:/2025 Work Priorities/12-stomata/02-data/02-bar plot")

library(tidyr)
library(dplyr)
library(purrr)

data <- read.table("pore_data.txt", header=T)
View(data)

df_long <- data %>%
  pivot_longer(
    cols = -sample, 
    names_to = "Phenotype", 
    values_to = "Value" 
  ) %>% select(Phenotype, Value) %>%
  arrange(Phenotype) 

View(df_long)

shapiro_annotation <- function(data, phenotype){
  
  # data <- df_long02; phenotype <- phenotype
  test <- shapiro.test(data$Value[data$Phenotype == phenotype])
  p_value <- test$p.value
  normality <- ifelse(p_value > 0.05, "Yes", "No")
  paste0("Normal:", normality, "\nP-value: ", round(p_value,4))
}

annotations <- data.frame(
  Phenotype = unique(df_long$Phenotype),
  label = sapply(unique(df_long$Phenotype), function(phenotype) shapiro_annotation(df_long, phenotype)),
  x =  0, y = 0.75, hjust = 1.1, vjust = 1.5
)
annotations

na.omit

norm_df <- df_long %>%
  group_by(Phenotype) %>%
  summarise(
    mean = mean(Value, na.rm=TRUE),
    sd = sd(Value, na.rm=TRUE),
    min_val = min(Value, na.rm=TRUE),
    max_val = max(Value, na.rm=TRUE)
  ) %>%
  mutate(x = map2(min_val, max_val, ~ seq(.x, .y, length.out = 100))) %>%
  unnest(x) %>%
  mutate(y = dnorm(x, mean = mean, sd = sd))

p <- ggplot(df_long, aes(x = Value, fill = Phenotype, color = Phenotype)) +
  geom_histogram(aes(y = after_stat(density)), position = "identity", alpha = 0.5, bins = 15) +
  geom_density(alpha = 0.7) +
  geom_line(data = norm_df, aes(x = x, y = y), color = "black", linetype = "dashed", size = 1) +
  facet_wrap(~ Phenotype, scales = "free", nrow = 2, ncol = 5) + 
  theme_bw() +
  labs(title = "Frequency Distribution and Normal Fit of Pore",
       x = " ",
       y = " ") +
  theme(legend.position = "none")