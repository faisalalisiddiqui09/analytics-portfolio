# Media mix regression: which channels drive sales?
# Data: data/red_bull.csv (columns: sales, twitter, facebook, banner, instagram, youtube, tv, ezine, region dummies)

library(psych)

Redbull <- read.csv("data/red_bull.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
head(Redbull)

# Relationships between variables
pairs.panels(Redbull[1:8])

# Full model
results <- lm(sales ~ twitter + facebook + banner + instagram + youtube + tv + ezine,
              data = Redbull)
summary(results)
# Findings: model p < 2.2e-16; R-squared 0.655 (about 65% of variation explained).
# Significant: Facebook (p = 0.003) and Banner (p < 0.001).
# Not significant: Twitter (p = 0.96) and YouTube (p = 0.77). TV is borderline (p = 0.077).

# Final model: significant channels only
final_results <- lm(sales ~ facebook + banner + instagram + ezine, data = Redbull)
summary(final_results)
# Adjusted R-squared 0.6546; p < 2.2e-16

# Was dropping three variables justified? (p = 0.37 means no significant loss of fit)
anova(final_results, results)

# Prediction at a given spend level (95% confidence interval for the average sales)
predict(final_results,
        data.frame(facebook = 300, banner = 77, instagram = 43, ezine = 6004),
        interval = "confidence")
# Expected sales about 119,053 (95% interval about 90,466 to 147,640)

# Interpretation: each coefficient is the change in sales (in currency units)
# for one extra unit of spend on that channel. About a third of the variation
# is unexplained (for example loyalty or other marketing mix elements).
