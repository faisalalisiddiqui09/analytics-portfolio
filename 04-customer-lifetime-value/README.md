# 04: Customer lifetime value

**Question:** how many purchases will each customer make, and what is each customer worth?

**Method:** Pareto/NBD model (CLVTools package) fitted on the first 300 days (estimation period), then individual-level predictions of future transactions and lifetime value.

**Script:** `shake_shack_clv.R`

**How to read the output:** the histogram shows predicted CLV per customer. Most customers are worth little and a small group is worth a lot, which is where retention effort should go.
