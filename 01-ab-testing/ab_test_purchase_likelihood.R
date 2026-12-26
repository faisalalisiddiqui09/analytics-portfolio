# A/B test: purchase likelihood (LP) of two test versions
# Data: data/AB_Test_Sample.csv (columns: Test, LP)

library(dplyr)
library(ggplot2)

ab <- read.csv("data/AB_Test_Sample.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
str(ab)

# Distribution by version
ggplot(ab, aes(x = Test, y = LP)) + geom_boxplot() + theme_classic()

# Step 1: hypotheses
#   Null: no difference in mean purchase likelihood between the versions
#   Alternative: there is a difference

# Step 2: choose the test
#   Two-sample, unpaired t-test: two independent groups are compared
#   Two-sided: no direction is assumed (the hypothesis uses "equal")

# Step 3: test statistic
# Student's t-test (equal variances assumed), as used in class
t.test(LP ~ Test, data = ab, var.equal = TRUE, paired = FALSE)
# Welch's t-test (does not assume equal variances), safer by default
t.test(LP ~ Test, data = ab, var.equal = FALSE, paired = FALSE)

# Step 4: result (from my run): t = -18.079, p < 0.05
# Step 5: conclusion: reject the null; version B has the higher mean purchase likelihood
