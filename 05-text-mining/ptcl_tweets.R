# Text mining of tweets about a company privatisation
# Data: data/ptcl_tweets.csv (column: text). Not shared: contains real users' posts.

library(tm)
library(syuzhet)
library(wordcloud)
library(RColorBrewer)

tweets <- read.csv("data/ptcl_tweets.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
text <- iconv(tweets$text, to = "utf-8")

# Remove links and @mentions (this also protects account names)
text <- gsub("http[[:alnum:][:punct:]]*", "", text)
text <- gsub("@[[:alnum:]_]+", "", text)

corpus <- Corpus(VectorSource(text))
corpus <- tm_map(corpus, content_transformer(tolower))
corpus <- tm_map(corpus, removeNumbers)
corpus <- tm_map(corpus, removePunctuation)
corpus <- tm_map(corpus, removeWords, stopwords("english"))
# Topic words that appear in nearly every tweet and carry no information
corpus <- tm_map(corpus, removeWords,
                 c("privatization", "privatisation", "private", "sector", "bill",
                   "need", "hope", "sir", "let", "know", "give", "use", "since"))
corpus <- tm_map(corpus, stripWhitespace)

tdm <- as.matrix(TermDocumentMatrix(corpus))
freq <- sort(rowSums(tdm), decreasing = TRUE)

barplot(freq[freq >= 50], las = 2, col = rainbow(50), main = "Words used at least 50 times")

d <- data.frame(word = names(freq), freq = freq)
head(d, 30)
set.seed(1234)
wordcloud(words = d$word, freq = d$freq, min.freq = 5, max.words = 30,
          random.order = FALSE, rot.per = 0.3, colors = brewer.pal(6, "Dark2"))

# Emotion scores (NRC lexicon)
s <- get_nrc_sentiment(text)
barplot(colSums(s), las = 2, col = rainbow(9), ylab = "Count",
        main = "Sentiment scores for the tweets")
