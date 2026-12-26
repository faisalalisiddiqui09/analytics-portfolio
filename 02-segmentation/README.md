# 02: Segmentation with k-means

**Question:** which customers, trips or companies behave alike?

**Method:** remove ID/label columns, standardise the variables, choose k with the elbow method (total within-cluster sum of squares), run k-means, plot and profile the clusters.

| Script | Data | What it shows |
|---|---|---|
| `kmeans_iris.R` | iris (built into R) | A first k-means run, checked against the known species |
| `utilities_clustering.R` | Utility companies | 5-cluster and 3-cluster solutions on demand, sales and fuel cost |
| `trip_clustering.R` | Trip details | Clustering of trips by their characteristics |
| `chipotle_segmentation.R` | Chipotle customer survey | Customer segments on patronage, age, taste and income |
| `grocer_segmentation.R` | Grocery customer data (Kaggle) | Customer segments from spending and demographic variables |

**Changes from the class versions:** variables are standardised before clustering (k-means is sensitive to scale), and `set.seed()` makes results repeatable.
