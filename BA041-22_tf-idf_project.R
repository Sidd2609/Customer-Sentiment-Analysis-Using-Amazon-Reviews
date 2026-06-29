remove(list=ls())

library(readxl)
library(dplyr)
library(tidytext)


data("stop_words")

apple <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Apple-iPhone.csv")
samsung <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Samsung-Galaxy.csv")
google <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Google-Pixel.csv")

apple$ID <- seq.int(nrow(apple))
samsung$ID <- seq.int(nrow(samsung))
google$ID <- seq.int(nrow(google))


################Apple#########################

tidy_apple <- apple %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_apple)

total_apple <- tidy_apple %>% group_by(ID) %>% summarise(total = sum(n)) #calculating total words per book

tidy_apple <- left_join(tidy_apple, total_apple) %>% group_by(ID)

apple_words <- tidy_apple %>% 
  bind_tf_idf(word, ID, n)

apple_words <- apple_words %>% group_by(word) %>% summarise(tot_tf_idf = sum(tf_idf)) %>%
  filter(!str_detect(word, "\\d+"))

apple_words %>%
  mutate(word = reorder(word, tot_tf_idf)) %>% top_n(15) %>% ggplot(aes(word, tot_tf_idf)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()

################Samsung#########################

tidy_samsung <- samsung %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_samsung)

total_samsung <- tidy_samsung %>% group_by(ID) %>% summarise(total = sum(n)) #calculating total words per book

tidy_samsung <- left_join(tidy_samsung, total_samsung) %>% group_by(ID)

samsung_words <- tidy_samsung %>% bind_tf_idf(word, ID, n)

samsung_words <- samsung_words %>% group_by(word) %>% summarise(tot_tf_idf = sum(tf_idf)) %>%
  filter(!str_detect(word, "\\d+"))

samsung_words %>%
  mutate(word = reorder(word, tot_tf_idf)) %>% top_n(15) %>% ggplot(aes(word, tot_tf_idf)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()

################Google#########################

tidy_google <- google %>% unnest_tokens(word, review_text) %>% count(ID, word, sort = TRUE) %>%
  anti_join(stop_words)
head(tidy_google)

total_google <- tidy_google %>% group_by(ID) %>% summarise(total = sum(n))

tidy_google <- left_join(tidy_google, total_google) %>% group_by(ID)

google_words <- tidy_google %>% bind_tf_idf(word, ID, n)

google_words <- google_words %>% group_by(word) %>% summarise(tot_tf_idf = sum(tf_idf)) %>%
  filter(!str_detect(word, "\\d+"))

google_words %>%
  mutate(word = reorder(word, tot_tf_idf)) %>% top_n(15) %>% ggplot(aes(word, tot_tf_idf)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()
