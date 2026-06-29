remove(list=ls())

library(readxl)
library(Hmisc)

apple <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Apple-iPhone.csv")
head(apple)
tail(apple)
str(apple)
complete.cases(apple)

samsung <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Samsung-Galaxy.csv")
head(samsung)
tail(samsung)
str(samsung)
complete.cases(samsung)


google <- read.csv("A:/College Data/IIM Ranchi/Study Material/BA Project/Data Set/Google-Pixel.csv")
head(google)
tail(google)
str(google)
complete.cases(google)


library(dplyr)
library(tidytext)
data("stop_words")

tidy_apple <- apple %>% unnest_tokens(word, review_text) %>% anti_join(stop_words) %>%
  select(review_rating, word)
tidy_apple

tidy_samsung <- samsung %>% unnest_tokens(word, review_text) %>% anti_join(stop_words) %>%
  select(review_rating, word)
tidy_samsung

tidy_google <- google %>% unnest_tokens(word, review_text) %>% anti_join(stop_words) %>%
  select(review_rating, word)
tidy_google

# counting the frequencies of unique words

tidy_apple %>% count(word, sort = TRUE)
tidy_samsung %>% count(word, sort = TRUE)
tidy_google %>% count(word, sort = TRUE)

library(ggplot2)
tidy_apple %>%
  count(word, sort = TRUE) %>% filter(n > 100) %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()

tidy_samsung %>%
  count(word, sort = TRUE) %>% filter(n > 100) %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()

tidy_google %>%
  count(word, sort = TRUE) %>% filter(n > 300) %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n)) +
  geom_col() +
  xlab(NULL) +
  coord_flip()

library(tidyr)
library(stringr)

phone <- bind_rows(mutate(tidy_apple, company = "apple"), mutate(tidy_samsung, company = "samsung"),
                   mutate(tidy_google, company = "google")) %>%
  mutate(word = str_extract(word, "[a-z']+")) %>%
  count(company, word) %>%
  group_by(company) %>%
  mutate(proportion = n / sum(n)) %>%
  select(-n) %>%
  spread(company, proportion) %>%
  gather(company, proportion, `samsung`:`google`)


phone  

library(scales)
library(ggplot2)

ggplot(phone, aes(
  x = proportion,
  y = `apple`,
  color = abs(`apple` - proportion))) +
  geom_abline(color = "gray40", lty = 2) +
  geom_jitter(alpha = 0.1, size = 2.5, width = 0.3, height = 0.3) + geom_text(aes(label = word), check_overlap = TRUE, vjust = 1.5) + scale_x_log10(labels = percent_format()) +
  scale_y_log10(labels = percent_format()) + scale_color_gradient(limits = c(0, 0.001),
                                                                  low = "darkslategray4", high = "gray75") + facet_wrap(~company, ncol = 2) +
  theme(legend.position="none") + labs(y = "apple", x = NULL)

#Conducts pearson correl tests b/w the word proportions of apple and each of the samsung and google
cor.test(data = phone[phone$company == "samsung",], ~ proportion + `apple`)
cor.test(data = phone[phone$company == "google",], ~ proportion + `apple`)

library(textdata)

sentiments
get_sentiments("afinn")
get_sentiments("bing")
get_sentiments("nrc")

bing_apple <- tidy_apple %>% inner_join(get_sentiments("bing"))
bing_apple

bing_apple_counts <- bing_apple %>% inner_join(get_sentiments("bing")) %>% 
  count(word, sentiment, sort = TRUE) %>% ungroup()
bing_apple_counts


bing_apple_counts %>%
  group_by(sentiment) %>%
  top_n(10) %>%
  ungroup() %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n, fill = sentiment)) + 
  geom_col(show.legend = FALSE) + facet_wrap(~sentiment, scales = "free_y") + 
  labs(y = "Contribution to sentiment",x=NULL)+ coord_flip()

library(wordcloud)
library(reshape2)

bing_apple_counts %>%
  acast(word ~ sentiment, value.var = "n", fill = 0) %>% comparison.cloud(colors = c("gray20", "gray80"),
                                                                          max.words = 100)



bing_samsung <- tidy_samsung %>% inner_join(get_sentiments("bing"))
bing_samsung

bing_samsung_counts <- bing_samsung %>% inner_join(get_sentiments("bing")) %>% 
  count(word, sentiment, sort = TRUE) %>% ungroup()
bing_samsung_counts

bing_samsung_counts %>%
  group_by(sentiment) %>%
  top_n(10) %>%
  ungroup() %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n, fill = sentiment)) + 
  geom_col(show.legend = FALSE) + facet_wrap(~sentiment, scales = "free_y") + 
  labs(y = "Contribution to sentiment",x=NULL)+ coord_flip()

bing_samsung_counts %>%
  acast(word ~ sentiment, value.var = "n", fill = 0) %>% comparison.cloud(colors = c("gray20", "gray80"),
                                                                          max.words = 100)

bing_google <- tidy_google %>% inner_join(get_sentiments("bing"))
bing_google

bing_google_counts <- bing_google %>% inner_join(get_sentiments("bing")) %>% 
  count(word, sentiment, sort = TRUE) %>% ungroup()
bing_google_counts


bing_google_counts %>%
  group_by(sentiment) %>%
  top_n(10) %>%
  ungroup() %>%
  mutate(word = reorder(word, n)) %>% ggplot(aes(word, n, fill = sentiment)) + 
  geom_col(show.legend = FALSE) + facet_wrap(~sentiment, scales = "free_y") + 
  labs(y = "Contribution to sentiment",x=NULL)+ coord_flip()

bing_google_counts %>%
  acast(word ~ sentiment, value.var = "n", fill = 0) %>% comparison.cloud(colors = c("gray20", "gray80"),
                                                                          max.words = 100)
