# Vehicle failures: modelling labour cost
# Data: data/vehicle.csv (fm = failure month, Mileage, lh = labour hours,
#                         lc = labour cost, mc = material cost, State)

library(psych)

vehicle <- read.csv("data/vehicle.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
head(vehicle)
names(vehicle)

# Relationships between mileage, labour hours and labour cost
pairs(vehicle[3:5])
pairs.panels(vehicle[3:5])

# Multiple regression: labour cost on mileage and labour hours
results <- lm(lc ~ Mileage + lh, data = vehicle)
summary(results)

# Simpler model: labour hours only
final_results <- lm(lc ~ lh, data = vehicle)
summary(final_results)
coef(final_results)
# Labour cost = 73.51 x labour hours - 0.2359

# Does adding mileage improve the model?
anova(final_results, results)
# p = 0.2008 > 0.05: mileage does NOT add significant explanatory power,
# so the simpler model (labour hours only) is preferred.

# Prediction for a 10-hour repair (95% confidence interval for the AVERAGE labour cost)
predict(final_results, data.frame(lh = 10), interval = "confidence")
# The average cost of a 10-hour repair is about 734 (95% interval about 728 to 740).
# Note: this is an interval for the average cost, not the minimum or maximum possible cost.
