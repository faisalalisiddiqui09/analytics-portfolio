# Clustering trips with k-means
# Data: data/trip_details.csv (a TripID column plus numeric trip variables)

tripDetails <- read.csv("data/trip_details.csv", header = TRUE)
str(tripDetails)
summary(tripDetails)

sum(is.na(tripDetails))
tripfinal <- tripDetails
tripfinal$TripID <- NULL   # an ID is not a clustering variable

# Standardise so no single variable dominates the distances
tripscaled <- as.data.frame(scale(tripfinal))

# Elbow method
k.max <- 10
wss <- sapply(1:k.max, function(k) kmeans(tripscaled, k, nstart = 25)$tot.withinss)
plot(1:k.max, wss, type = "b",
     xlab = "Number of clusters: K", ylab = "Total within-clusters sum of squares")

set.seed(123)
tripCluster <- kmeans(tripscaled, centers = 3, nstart = 25)
tripCluster$size

# Cluster profile in original units
aggregate(tripfinal, by = list(cluster = tripCluster$cluster), FUN = mean)

plot(tripDetails[c("TripID", "TripLength")], col = tripCluster$cluster)
