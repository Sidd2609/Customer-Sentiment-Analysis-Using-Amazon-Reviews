remove(list=ls())

library(readxl)
library(dplyr)
library(tidytext)

apple_polarity <- read_excel("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/apple_polarity.xlsx")
samsung_polarity <- read_excel("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/samsung_polarity.xlsx")
google_polarity <- read_excel("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/google_polarity.xlsx")

apple_polarity$ID <- seq.int(nrow(apple_polarity))
samsung_polarity$ID <- seq.int(nrow(samsung_polarity))
google_polarity$ID <- seq.int(nrow(google_polarity))

#############################Apple###########################

tidy_apple <- apple_polarity %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_apple)

total_apple <- tidy_apple %>% group_by(ID) %>% summarise(total = sum(n)) #calculating total words per book

tidy_apple <- left_join(tidy_apple, total_apple) %>% group_by(ID)

sentiment_apple <- left_join(tidy_apple, apple_polarity) %>% select(ID, word, n, total, review_rating, polarity, subjectivity)

sentiment_apple$review_rating <- factor(sentiment_apple$review_rating)

model <- lm(polarity ~ total + review_rating + subjectivity, data = sentiment_apple)

summary(model)

#############################Samsung###########################

tidy_samsung <- samsung_polarity %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_samsung)

total_samsung <- tidy_samsung %>% group_by(ID) %>% summarise(total = sum(n)) #calculating total words per book

tidy_samsung <- left_join(tidy_samsung, total_samsung) %>% group_by(ID)

sentiment_samsung <- left_join(tidy_samsung, samsung_polarity) %>% select(ID, word, n, total, review_rating, polarity, subjectivity)

sentiment_samsung$review_rating <- factor(sentiment_samsung$review_rating)

model <- lm(polarity ~ total + review_rating + subjectivity, data = sentiment_samsung)

summary(model)

#############################Google###########################

tidy_google <- google_polarity %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_google)

total_google <- tidy_google %>% group_by(ID) %>% summarise(total = sum(n)) #calculating total words per book

tidy_google <- left_join(tidy_google, total_google) %>% group_by(ID)

sentiment_google <- left_join(tidy_google, google_polarity) %>% select(ID, word, n, total, review_rating, polarity, subjectivity)

sentiment_google$review_rating <- factor(sentiment_google$review_rating)

model <- lm(polarity ~ total + review_rating + subjectivity, data = sentiment_google)

summary(model)
