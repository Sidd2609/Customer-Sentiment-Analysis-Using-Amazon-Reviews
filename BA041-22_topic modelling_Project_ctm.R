remove(list=ls())

apple <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Apple-iPhone.csv", fileEncoding = "latin1")
samsung <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Samsung-Galaxy.csv")
google <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Google-Pixel.csv")

library(tm)
library(SnowballC)
library(wordcloud)
library(knitr) 
library(kableExtra) 
library(DT)
library(tm)
library(topicmodels) # LDA, CTM
library(reshape2)
library(ggplot2)
library(pals)
library(lda)
library(ldatuning) # Choosing k
library(flextable)
library(dplyr)

################# Apple Topic Modelling ###################################

apple_corpus <- Corpus(VectorSource(apple$review_text)) # construct a corpus from the text data
apple_corpus <- tm_map(apple_corpus, content_transformer(tolower)) # convert all text in the corpus to lowercase
apple_corpus <- tm_map(apple_corpus, removeNumbers) # removes all numeric digits from the corpus
apple_corpus <- tm_map(apple_corpus, removePunctuation) # removes all punctuation from the corpus
apple_corpus <- tm_map(apple_corpus, removeWords, c("the", "and", stopwords("english"))) # removes stopwords
apple_corpus <- tm_map(apple_corpus, stripWhitespace) # removes excess whitespaces from the text in the corpus

inspect(apple_corpus[1])
apple_dtm <- DocumentTermMatrix(apple_corpus) 
apple_dtm

apple_dtm <- removeSparseTerms(apple_dtm, 0.90)
apple_dtm

empty_rows <- which(rowSums(as.matrix(apple_dtm)) == 0)

apple_dtm <- apple_dtm[-empty_rows, ]

result <- FindTopicsNumber(
  apple_dtm,
  topics = seq(from = 2, to = 15, by = 1),
  metrics = c("CaoJuan2009","Deveaud2014"),
  method = "VEM",
  control = list(seed = 831),
  mc.cores = 2L,
  verbose = TRUE)

FindTopicsNumber_plot(result)

apple_ctm <- CTM(apple_dtm, k = 3, control=list(seed=831))
apple_ctm

library(tidytext)
apple_topics <- tidy(apple_ctm, matrix = "beta")
apple_topics

library(dplyr)
apple_top_terms <- apple_topics %>%
  group_by(topic) %>%
  top_n(10, beta) %>%
  ungroup() %>%
  arrange(topic, -beta)

apple_top_terms %>%
  mutate(term = reorder(term, beta)) %>%
  ggplot(aes(term, beta, fill = factor(topic))) +
  geom_col(show.legend = FALSE) +
  facet_wrap(~ topic, scales = "free") +
  coord_flip()

################# Samsung Topic Modelling ###################################

samsung_corpus <- Corpus(VectorSource(samsung$review_text)) # construct a corpus from the text data
samsung_corpus <- tm_map(samsung_corpus, content_transformer(tolower)) # convert all text in the corpus to lowercase
samsung_corpus <- tm_map(samsung_corpus, removeNumbers) # removes all numeric digits from the corpus
samsung_corpus <- tm_map(samsung_corpus, removePunctuation) # removes all punctuation from the corpus
samsung_corpus <- tm_map(samsung_corpus, removeWords, c("the", "and", stopwords("english"))) # removes stopwords
samsung_corpus <- tm_map(samsung_corpus, stripWhitespace) # removes excess whitespaces from the text in the corpus

inspect(samsung_corpus[1])
samsung_dtm <- DocumentTermMatrix(samsung_corpus) 
samsung_dtm

samsung_dtm <- removeSparseTerms(samsung_dtm, 0.95)
samsung_dtm

empty_rows <- which(rowSums(as.matrix(samsung_dtm)) == 0)

samsung_dtm <- samsung_dtm[-empty_rows, ]

result <- FindTopicsNumber(
  samsung_dtm,
  topics = seq(from = 2, to = 15, by = 1),
  metrics = c("CaoJuan2009", "Arun2010", "Deveaud2014"),
  method = "VEM",
  control = list(seed = 831),
  mc.cores = 2L,
  verbose = TRUE)

FindTopicsNumber_plot(result)

samsung_ctm <- CTM(samsung_dtm, k = 5, control=list(seed=831))
samsung_ctm

library(tidytext)
samsung_topics <- tidy(samsung_ctm, matrix = "beta")
samsung_topics

samsung_top_terms <- samsung_topics %>%
  group_by(topic) %>%
  top_n(10, beta) %>%
  ungroup() %>%
  arrange(topic, -beta)

samsung_top_terms %>%
  mutate(term = reorder(term, beta)) %>%
  ggplot(aes(term, beta, fill = factor(topic))) +
  geom_col(show.legend = FALSE) +
  facet_wrap(~ topic, scales = "free") +
  coord_flip()

################# Google Topic Modelling ###################################

google_corpus <- Corpus(VectorSource(google$review_text)) # construct a corpus from the text data
google_corpus <- tm_map(google_corpus, content_transformer(tolower)) # convert all text in the corpus to lowercase
google_corpus <- tm_map(google_corpus, removeNumbers) # removes all numeric digits from the corpus
google_corpus <- tm_map(google_corpus, removePunctuation) # removes all punctuation from the corpus
google_corpus <- tm_map(google_corpus, removeWords, c("the", "and", stopwords("english"))) # removes stopwords
google_corpus <- tm_map(google_corpus, stripWhitespace) # removes excess whitespaces from the text in the corpus

inspect(google_corpus[1])
google_dtm <- DocumentTermMatrix(google_corpus) 
google_dtm

google_dtm <- removeSparseTerms(google_dtm, 0.95)
google_dtm

empty_rows <- which(rowSums(as.matrix(google_dtm)) == 0)

google_dtm <- google_dtm[-empty_rows, ]

result <- FindTopicsNumber(
  google_dtm,
  topics = seq(from = 2, to = 15, by = 1),
  metrics = c("CaoJuan2009", "Arun2010", "Deveaud2014"),
  method = "VEM",
  control = list(seed = 831),
  mc.cores = 2L,
  verbose = TRUE)

FindTopicsNumber_plot(result)

google_ctm <- CTM(google_dtm, k = 5, control=list(seed=831))
google_ctm

library(tidytext)
google_topics <- tidy(google_ctm, matrix = "beta")
google_topics

google_top_terms <- google_topics %>%
  group_by(topic) %>%
  top_n(10, beta) %>%
  ungroup() %>%
  arrange(topic, -beta)

google_top_terms %>%
  mutate(term = reorder(term, beta)) %>%
  ggplot(aes(term, beta, fill = factor(topic))) +
  geom_col(show.legend = FALSE) +
  facet_wrap(~ topic, scales = "free") +
  coord_flip()

str(google)
