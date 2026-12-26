# Moderation analysis: does the effect of one marketing channel depend on another variable?
# Data: data/red_bull.csv (sales, channels, and dummy variables for regions: north, east, west)
#
# Two-step method:
#   Step 1: test the interaction term
#   Step 2: follow-up (spotlight) analysis at each level of the moderator

Redbull <- read.csv("data/red_bull.csv", header = TRUE, fileEncoding = "UTF-8-BOM")

# Control for a region (example: north)
results_north <- lm(sales ~ twitter + banner + facebook + instagram + youtube +
                      tv + ezine + north, data = Redbull)
summary(results_north)

# --- Example 1: Instagram spend x North region (a yes/no moderator) ---
# Step 1: interaction
results_IGxN <- lm(sales ~ instagram * north, data = Redbull)
summary(results_IGxN)
# Interaction p = 0.047: the effect of Instagram spend depends on the region

# Step 2: effect of Instagram spend inside each region
# (reverse the coding to read the slope for the other group)
Redbull$nonnorth <- !Redbull$north
results_IGxnonN <- lm(sales ~ instagram * nonnorth, data = Redbull)
summary(results_IGxnonN)
# Reading from my class output: an extra unit of Instagram spend is associated with
# about +100.6 in sales outside the north and about -40 in the north.

# --- Example 2: E-zine spend x West region ---
results_EZxW <- lm(sales ~ ezine * west, data = Redbull)
summary(results_EZxW)   # interaction is marginal

Redbull$nonwest <- !Redbull$west
results_EZxnonW <- lm(sales ~ ezine * nonwest, data = Redbull)
summary(results_EZxnonW)
# Reading from my class output: e-zine effect is about 12 outside the west (p < 0.05)
# and about 17.8 in the west (p = 0.056, borderline).

# --- Example 3: Instagram x Facebook (a continuous moderator) ---
# Step 1: interaction
results_igfb <- lm(sales ~ instagram * facebook, data = Redbull)
summary(results_igfb)   # interaction p about 0.08 (marginal)

# Step 2: spotlight analysis at the mean, +1 SD and -1 SD of Facebook spend
Redbull$cFacebook <- Redbull$facebook - mean(Redbull$facebook)
sdFb <- sd(Redbull$cFacebook)

# At average Facebook spend
summary(lm(sales ~ instagram * cFacebook, data = Redbull))
# At high Facebook spend (+1 SD): shifting the centre makes the slope read at +1 SD
Redbull$cFacebookHIGH <- Redbull$cFacebook - sdFb
summary(lm(sales ~ instagram * cFacebookHIGH, data = Redbull))
# At low Facebook spend (-1 SD)
Redbull$cFacebookLOW <- Redbull$cFacebook + sdFb
summary(lm(sales ~ instagram * cFacebookLOW, data = Redbull))
# Reading from my class output: extra Instagram spend is associated with about +97.5 in sales
# at average Facebook spend, +73.3 at high Facebook spend and +121 at low Facebook spend.
# Instagram works best when Facebook spend is low: the two channels overlap.
