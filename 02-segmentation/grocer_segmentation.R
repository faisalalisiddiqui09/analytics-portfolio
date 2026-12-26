# Customer segmentation for grocery shoppers
# Data: data/grocer.csv (public: Kaggle "Customer Personality Analysis")

Grocer <- read.csv("data/grocer.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
str(Grocer)

sum(is.na(Grocer))
Grocer_Clean <- na.omit(Grocer)
sum(is.na(Grocer_Clean))
colnames(Grocer_Clean)

# Remove identifiers and non-numeric fields
Grocer_Clean$ID <- NULL
Grocer_Clean$Dt_Customer <- NULL
Grocer_Clean$NumDealsPurchases <- NULL
# Keep numeric columns only (k-means needs numbers)
Grocer_Num <- Grocer_Clean[sapply(Grocer_Clean, is.numeric)]

# Standardise: income and spending are on very different scales
nor <- as.data.frame(scale(Grocer_Num))

# Elbow method
k.max <- 10
wss <- sapply(1:k.max, function(k) kmeans(nor, k, nstart = 25)$tot.withinss)
plot(1:k.max, wss, type = "b",
     xlab = "Number of clusters: K", ylab = "Total within-clusters sum of squares")

set.seed(123)
grocercluster <- kmeans(nor, centers = 3, nstart = 25)
grocercluster$size

# Cluster profile in original units
aggregate(Grocer_Num, by = list(cluster = grocercluster$cluster), FUN = mean)
