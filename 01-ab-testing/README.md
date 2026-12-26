# 01: A/B testing

**Question:** does one version (page, game design, price) lead to a different outcome?

**Method:** five-step hypothesis testing: state the null, choose one- or two-sided, choose the test, compute it, conclude.

| Script | Question | Result |
|---|---|---|
| `ab_test_purchase_likelihood.R` | Does version B change average purchase likelihood? | t = -18.08, p < 0.05: reject the null, version B has the higher mean |
| `cookie_cats_retention.R` | Does moving the first gate from level 30 to 40 change player retention? | 1-day: t = 1.78, p = 0.074 (not significant). 7-day: t = 3.16, p = 0.0016 (significant). Recommendation: keep the gate at level 30 |
| `price_intent_test.R` | Do two segments differ in purchase intent at price points 45 and 65? | At 45: t = 1.70, p = 0.092 (not significant). At 65: t = -6.52, p < 0.001 |

**Note:** results are as reported in my original coursework output. Run the scripts with the data to reproduce them.
