# Text mining of hotel reviews
# Data: data/trip_advisor_reviews.csv (column: review)

library(tm)
library(syuzhet)
library(wordcloud)
library(RColorBrewer)

reviews <- read.csv("data/trip_advisor_reviews.csv", header = TRUE, fileEncoding = "UTF-8-BOM")
text_all <- iconv(reviews$review, to = "utf-8")

# Reusable cleaning function
clean_corpus <- function(text, extra_stopwords = character(0)) {
  corpus <- Corpus(VectorSource(text))
  corpus <- tm_map(corpus, content_transformer(tolower))
  corpus <- tm_map(corpus, removeNumbers)
  corpus <- tm_map(corpus, removePunctuation)
  corpus <- tm_map(corpus, removeWords, stopwords("english"))
  corpus <- tm_map(corpus, removeWords, extra_stopwords)
  corpus <- tm_map(corpus, stripWhitespace)
  corpus
}

# Word frequencies and word cloud for a corpus
word_freq <- function(corpus, min_count = 100) {
  tdm <- as.matrix(TermDocumentMatrix(corpus))
  freq <- sort(rowSums(tdm), decreasing = TRUE)
  barplot(freq[freq >= min_count], las = 2, col = rainbow(50),
          main = paste("Words used at least", min_count, "times"))
  d <- data.frame(word = names(freq), freq = freq)
  set.seed(1234)
  wordcloud(words = d$word, freq = d$freq, min.freq = 5, max.words = 30,
            random.order = FALSE, rot.per = 0.3, colors = brewer.pal(6, "Dark2"))
  head(d, 30)
}

# Overall analysis (generic hotel words removed because they carry no information)
generic_words <- c("hotel", "room", "rooms", "city")
corpus_all <- clean_corpus(text_all, generic_words)
word_freq(corpus_all)

# Emotion scores for all reviews
sent_all <- get_nrc_sentiment(text_all)
barplot(colSums(sent_all), las = 2, col = rainbow(9), ylab = "Count",
        main = "Total sentiment scores")

# Emotion scores for selected reviews (example: reviews 995 to 1000, and review 4)
sent_sel <- get_nrc_sentiment(text_all[995:1000])
barplot(colSums(sent_sel), las = 2, col = rainbow(9), ylab = "Count",
        main = "Sentiment scores for reviews 995 to 1000")
sent_4 <- get_nrc_sentiment(text_all[4])
barplot(colSums(sent_4), las = 2, col = rainbow(9), ylab = "Count",
        main = "Sentiment scores for review 4")
