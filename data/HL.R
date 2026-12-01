library(tidyverse)
library(janitor)
data <- read.csv("HLTable.csv")
head(data)
names(data)
dim(data)
str(data)
str(analysis_data)
summary(data)
summary(analysis_data)
colSums(is.na(data))
sum(duplicated(data))
), ]
dim(analysis_data)
head(analysis_data)


colSums(is.na(analysis_data))

analysis_data <- data[complete.cases(
  data[, c("hl_wrc_plus",
           "sonraki_sezon_wrc_plus")]
), ]

mean(analysis_data$hl_wrc_plus)
mean(analysis_data$genel_wrc_plus)
mean(analysis_data$sonraki_sezon_wrc_plus)

cor(
  analysis_data$hl_wrc_plus,
  analysis_data$sonraki_sezon_wrc_plus
)

model1 <- lm(
  sonraki_sezon_wrc_plus ~ hl_wrc_plus,
  data = analysis_data
)

summary(model1)

plot(
  analysis_data$hl_wrc_plus,
  analysis_data$sonraki_sezon_wrc_plus,
  main = "High Leverage wRC+ vs Next Season wRC+",
  xlab = "High Leverage wRC+",
  ylab = "Next Season wRC+",
  pch = 19
)

abline(model1, col = "red", lwd = 2)

write.csv(
  analysis_data,
  "HLTable.csv",
  row.names = FALSE
)