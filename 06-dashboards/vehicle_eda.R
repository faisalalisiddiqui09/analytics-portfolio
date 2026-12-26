# Exploratory data analysis of vehicle failures
# Data: data/vehicle.csv
#   fm = failure month, Mileage = mileage at failure, lh = labour hours,
#   lc = labour cost, mc = material cost, State = state where the failure occurred

library(psych)
library(ggplot2)

vehicle <- read.csv("data/vehicle.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
str(vehicle)
head(vehicle)
tail(vehicle)

# Distribution of labour cost (positively skewed)
hist(vehicle$lc, breaks = 30, xlim = c(0, 1500), ylim = c(0, 1000),
     col = "green", xlab = "Labour cost", main = "Labour cost")

# Failures by state
counts <- table(vehicle$State)
barplot(counts, col = "blue", xlab = "State", main = "Vehicle failures by state")

# Mileage at failure by state
boxplot(Mileage ~ State, data = vehicle, main = "Mileage at failure by state")

# Labour cost versus labour hours: strong positive relationship (more hours, higher cost)
plot(vehicle$lh, vehicle$lc, xlab = "Labour hours", ylab = "Labour cost",
     main = "Relationship of labour hours and cost")

# Correlation panel for failure month, mileage, labour hours and labour cost
pairs.panels(vehicle[2:5])

# Failure month against mileage, coloured by state
ggplot(vehicle, aes(x = Mileage, y = fm, color = State)) + geom_point() +
  labs(y = "Failure month")
