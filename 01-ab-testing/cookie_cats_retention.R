# A/B test: Cookie Cats mobile game, gate at level 30 vs level 40
# Data: data/Cookie_Cats.csv (public, Kaggle). Columns: version, retention_1, retention_7

library(dplyr)
library(ggplot2)

cc <- read.csv("data/Cookie_Cats.csv", header = TRUE)
# Retention columns are TRUE/FALSE; convert to 0/1 for averages
cc$retention_1 <- as.integer(as.logical(cc$retention_1))
cc$retention_7 <- as.integer(as.logical(cc$retention_7))
str(cc)

# Users per version
cc %>% group_by(version) %>% summarise(users = n())

# Retention per version
AB <- cc %>%
  group_by(version) %>%
  summarise(users = n(), Avg_1 = mean(retention_1), Avg_7 = mean(retention_7))
AB

ggplot(AB, aes(x = version, y = Avg_1)) + geom_col(aes(fill = version)) +
  labs(y = "1-day retention")
ggplot(AB, aes(x = version, y = Avg_7)) + geom_col(aes(fill = version)) +
  labs(y = "7-day retention")

# Hypotheses
#   Null: retention is the same for both versions
#   Alternative: retention differs (two-sided, two independent groups)

# t-test as used in class
t.test(retention_1 ~ version, data = cc, var.equal = TRUE)
t.test(retention_7 ~ version, data = cc, var.equal = TRUE)

# Retention is a yes/no outcome, so a test of two proportions is the more
# natural choice; it gives a very similar answer with this many users
success1 <- tapply(cc$retention_1, cc$version, sum)
n <- tapply(cc$retention_1, cc$version, length)
prop.test(success1, n)
success7 <- tapply(cc$retention_7, cc$version, sum)
prop.test(success7, n)

# Results (from my run): 1-day t = 1.7841, p = 0.07441 (not significant)
#                        7-day t = 3.1645, p = 0.001554 (significant)
# Recommendation: keep the gate at level 30 to protect retention
