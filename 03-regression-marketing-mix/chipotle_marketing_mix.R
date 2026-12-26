# Marketing mix regression for a Chipotle customer survey
# Data: data/chipotle.csv (p30 = purchases in last 30 days; attitude items for the marketing mix)

chipotle <- read.csv("data/chipotle.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
head(chipotle)
sum(is.na(chipotle))
cleandata <- na.omit(chipotle)

# Simple regression: convenience only
results <- lm(p30 ~ chipotleconvenient, data = cleandata)
summary(results)

# Multiple regression: all marketing mix variables
results_updated <- lm(p30 ~ chipotleconvenient + chipotlevariety + chipotleprice +
                        chipotlehealthy + chipotletaste + chipotleambience,
                      data = cleandata)
summary(results_updated)

# Coefficients (excluding the intercept)
barplot(coef(results_updated)[-1], col = "blue", las = 2,
        ylab = "Coefficient", main = "Effect of each marketing mix variable")

# Does the larger model fit significantly better?
anova(results, results_updated)
