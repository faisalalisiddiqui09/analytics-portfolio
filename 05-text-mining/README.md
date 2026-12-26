# 05: Text mining and sentiment analysis

**Question:** what do customers and the public talk about, and how do they feel?

**Method:** clean text (lower case, remove numbers, punctuation, stop words, links), build a term-document matrix, count frequent words, draw word clouds and score emotions with the NRC sentiment lexicon.

| Script | Data | Output |
|---|---|---|
| `tripadvisor_reviews.R` | Hotel reviews | Frequent words, word cloud and emotion scores for the full set and single reviews |
| `ptcl_tweets.R` | Tweets about a company privatisation | Frequent words, word cloud and emotion scores |

**Privacy:** the tweet data contains real users' posts and account names, so it is not included. The script removes @mentions and links before analysis.
