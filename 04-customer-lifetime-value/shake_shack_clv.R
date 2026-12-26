# Customer lifetime value with the Pareto/NBD model
# Data: data/shake_shack.csv (columns: customerid, date, amount; dates as day-month-year)

library(CLVTools)

SS <- read.csv("data/shake_shack.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
colnames(SS)

sum(is.na(SS))
SS_clean <- na.omit(SS)

# Prepare data: the first 300 days are used to estimate the model
SS_clv <- clvdata(SS_clean,
                  date.format = "dmy",
                  time.unit = "day",
                  estimation.split = 300,
                  name.id = "customerid",
                  name.date = "date",
                  name.price = "amount")
SS_clv

# Estimate model parameters
est_ss <- pnbd(clv.data = SS_clv)
est_ss
coef(est_ss)

# Predict at the individual customer level
results <- predict(est_ss)
print(results)

# Distribution of predicted CLV
hist(results$predicted.CLV, col = "steelblue",
     xlab = "Predicted CLV", main = "Predicted customer lifetime value",
     xlim = c(0, 20), breaks = 40)
