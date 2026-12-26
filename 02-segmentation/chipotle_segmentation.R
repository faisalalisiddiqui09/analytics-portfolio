# Customer segmentation for a Chipotle survey
# Data: data/chipotle.xlsx (survey with demographics, patronage and attitude items)

library(readxl)

newchipotle <- read_excel("data/chipotle.xlsx")
str(newchipotle)
head(newchipotle)

# Missing values
sum(is.na(newchipotle))
chipotleupdated <- na.omit(newchipotle)
sum(is.na(chipotleupdated))

# Drop variables that are not used as segmentation bases
drop_cols <- c("top1", "sm", "wom", "walk", "billboard", "chipotleconvenient")
chipotleupdated <- chipotleupdated[, !(names(chipotleupdated) %in% drop_cols)]

# Standardise
nor <- as.data.frame(scale(chipotleupdated))

# Elbow method
k.max <- 12
wss <- sapply(1:k.max, function(k) kmeans(nor, k, nstart = 25)$tot.withinss)
plot(1:k.max, wss, type = "b",
     xlab = "Number of Clusters K", ylab = "Total within-clusters sum of squares")

# Five-cluster solution on all variables
set.seed(123)
kc <- kmeans(nor, centers = 5, nstart = 25)
kc$size
plot(chipotleupdated[c("patronage", "income")], col = kc$cluster)

# Three-cluster solution on selected variables
set.seed(123)
ksel <- kmeans(nor[c("age", "chipotletaste", "patronage")], centers = 3, nstart = 25)
ksel$size
plot(chipotleupdated[c("patronage", "age")], col = ksel$cluster)
plot(chipotleupdated[c("patronage", "spending")], col = ksel$cluster)

# Profile of the segments (original units)
aggregate(chipotleupdated[c("age", "chipotletaste", "patronage")],
          by = list(cluster = ksel$cluster), FUN = mean)
