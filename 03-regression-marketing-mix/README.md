# 03: Regression and marketing mix

**Question:** which marketing activities (or operational factors) drive the outcome, and by how much?

**Method:** simple and multiple linear regression, model comparison with ANOVA, predictions with 95% intervals, and moderation (interaction) analysis with follow-up (spotlight) tests.

| Script | Outcome and drivers | Key findings (from my run) |
|---|---|---|
| `chipotle_marketing_mix.R` | Purchase frequency (p30) explained by convenience, variety, price, healthiness, taste, ambience | Compares a one-variable model with the full marketing mix model |
| `red_bull_regression.R` | Sales explained by seven media channels | Model explains about 65% of the variation in sales. Facebook and banner are significant; Twitter and YouTube are not; TV is borderline (p = 0.077). Final model keeps Facebook, banner, Instagram and e-zine |
| `moderation_analysis.R` | Does the effect of one channel depend on another variable? | Instagram x North interaction p = 0.047. Instagram x Facebook p about 0.08 (marginal) |
| `vehicle_regression.R` | Labour cost explained by labour hours and mileage | Labour cost = 73.51 x labour hours - 0.2359. Adding mileage does not improve the model (ANOVA p = 0.2008) |

**How to read the coefficients:** in the Red Bull data a coefficient is the change in revenue (in currency units) for one extra unit of spend on that channel, not a percentage.
