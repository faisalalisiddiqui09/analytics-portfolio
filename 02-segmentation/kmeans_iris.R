# K-means on the iris flower data, checked against the known species
data(iris)
str(iris)

# Remove the label: clustering does not use the outcome
iris_features <- iris
iris_features$Species <- NULL
sum(is.na(iris_features))

set.seed(123)
results <- kmeans(iris_features, centers = 3, nstart = 25)  # 3 clusters because there are 3 species
results$size

# How well do clusters match the species?
table(iris$Species, results$cluster)

plot(iris[c("Petal.Length", "Petal.Width")], col = iris$Species,
     main = "Actual species")
plot(iris[c("Petal.Length", "Petal.Width")], col = results$cluster,
     main = "K-means clusters")
plot(iris[c("Sepal.Length", "Sepal.Width")], col = iris$Species,
     main = "Actual species")
plot(iris[c("Sepal.Length", "Sepal.Width")], col = results$cluster,
     main = "K-means clusters")
