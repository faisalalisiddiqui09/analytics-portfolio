# Segmenting utility companies with k-means
# Data: data/utilities.csv (columns include Company, Sales, D.Demand, Fuel_Cost)

mydata <- read.csv("data/utilities.csv", header = TRUE)
str(mydata)

# Exploratory scatter plot with company labels
plot(mydata$Sales, mydata$Fuel_Cost, xlab = "Sales", ylab = "Fuel cost")
text(mydata$Sales, mydata$Fuel_Cost, labels = mydata$Company, pos = 4, cex = 0.5)

# Cleaning
sum(is.na(mydata))
final <- mydata
final$Company <- NULL

# Standardise (mean 0, standard deviation 1)
nor <- as.data.frame(scale(final))

# Elbow method: look for the bend in total within-cluster sum of squares
k.max <- 10
wss <- sapply(1:k.max, function(k) kmeans(nor, k, nstart = 25)$tot.withinss)
plot(1:k.max, wss, type = "b",
     xlab = "Number of clusters K", ylab = "Total within-clusters sum of squares")

# Solution with all variables
set.seed(123)
kc <- kmeans(nor, centers = 5, nstart = 25)
kc$size
plot(mydata[c("D.Demand", "Sales")], col = kc$cluster)

# Solution on selected segmentation variables
set.seed(123)
ksel <- kmeans(nor[, c("D.Demand", "Sales", "Fuel_Cost")], centers = 3, nstart = 25)
ksel$size
plot(mydata[c("D.Demand", "Sales")], col = ksel$cluster)
