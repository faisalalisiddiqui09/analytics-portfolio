# Purchase intent at two price points ($45 and $65) for two consumer segments
# Data: data/Intent_Data.csv (columns: segment, Price_45, Price_65)

library(dplyr)
library(ggplot2)

intent <- read.csv("data/Intent_Data.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
str(intent)

# Segment sizes and average intent
FFSF <- intent %>%
  group_by(segment) %>%
  summarise(observers = n(), Price45 = mean(Price_45), Price65 = mean(Price_65))
FFSF

ggplot(FFSF, aes(x = segment, y = Price45)) + geom_col(aes(fill = segment)) +
  labs(y = "Mean purchase intent at $45")
ggplot(FFSF, aes(x = segment, y = Price65)) + geom_col(aes(fill = segment)) +
  labs(y = "Mean purchase intent at $65")

# Hypotheses (tested once per price point)
#   Null: the two segments have the same mean purchase intent
#   Alternative: the segments differ (two-sided, independent groups)

t.test(Price_45 ~ segment, data = intent, var.equal = TRUE)
t.test(Price_65 ~ segment, data = intent, var.equal = TRUE)

# Results (from my run):
#   $45: t = 1.6966, df = 128, p = 0.09219 (no significant difference)
#   $65: t = -6.5239, df = 128, p = 1.447e-09 (significant difference)
