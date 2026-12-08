library(tidyverse)

harm_index <- read_csv("gambling-harm-index.csv")
quitting_apps <- read_csv("quit-gambling-apps.csv")
recovery_term <- read_csv("recovery-glossary.csv")
self_exclusion_program <- read_csv("self-exclusion-programs.csv") 

head(quitting_apps, 10)
head(recovery_term, 5)

library(ggplot2)

helpline_change_order = harm_index %>% group_by(helpline_yoy_change) %>% tally() %>% 
  arrange(desc(n))%>% 
  pull(helpline_yoy_change)

ggplot(harm_index, aes(factor(helpline_yoy_change, helpline_change_order))) +
  geom_histogram(aes(fill=state_code), position ="dodge", stat="count")


ggplot(harm_index, aes(factor(helpline_yoy_change, helpline_change_order))) +
  geom_histogram(aes(fill=state_funds_pg_services_fy2025), position ="dodge", stat="count")

harm_index$state_funds_pg_services_fy2025

harm_index$helpline_rate_per_100k_2025
head(harm_index %>% pull(helpline_rate_per_100k_2025))

harm_index %>% group_by(helpline_rate_per_100k_2025) %>% tally() %>% arrange(desc(n))
harm_index %>% group_by(state_funds_pg_services_fy2025) %>% tally()

quitting_apps %>% group_by(primary_genre) %>% tally() %>% arrange(desc(n))
ggplot(harm_index, aes(helpline_yoy_change)) + geom_density()

ggplot(quitting_apps, aes(primary_genre)) + 
  geom_histogram(stat = "count", position="dodge", aes(fill=app_store_category))


ggplot(quitting_apps, aes(primary_genre)) + 
  geom_histogram(stat = "count", position="dodge", aes(fill=gambling_specific))

ggplot(quitting_apps, aes(primary_genre)) + 
  geom_histogram(stat = "count", position="dodge", aes(fill=content_advisory_rating))

ggplot(quitting_apps, aes(primary_genre)) + 
  geom_histogram(stat = "count", position="dodge", aes(fill=content_advisory_rating)) +
  facet_wrap(~content_advisory_rating)

ggplot(quitting_apps, aes(content_advisory_rating)) + 
  geom_density(position="dodge", aes(fill=primary_genre), bw = 15) +
  facet_wrap(~primary_genre)

ggplot(quitting_apps, aes(primary_genre, average_user_rating)) + geom_boxplot(bw=7)

ggplot(quitting_apps, aes(primary_genre, months_since_update)) + geom_boxplot(bw=7)

ggplot(quitting_apps, aes(months_since_update)) + 
  geom_density(position="dodge") +
  facet_wrap(~primary_genre)

ggplot(quitting_apps, aes(months_since_update, average_user_rating)) + 
  geom_smooth() +
  facet_wrap(~primary_genre)

genre_count <- quitting_apps %>% group_by(primary_genre) %>% tally() %>% arrange(desc(n))
genre_count

quitting_apps %>% group_by(primary_genre) %>% tally() %>% arrange(desc(n)) %>%
  group_by(n) %>% tally()

genre_count_order <- genre_count %>% pull(primary_genre)

ggplot(quitting_apps, aes(factor(primary_genre, genre_count_order))) + 
  geom_histogram(stat="count")

ggplot()
geom_smooth()
#parse_age <-function(age){
#  age %>% str_replace("\\[","") %>% str_replace("\\)","") %>% 
#str_replace("-.*","") %>%
#as.numeric() %>%
#`+`(5)
#}

#Maybe I can do comparison with the states with the self exclusion program vs not? 
#-------
#from harm_index: helpline contacts, rates
#helpline yoy change, 2025 state funds (yes/no)

#------
#quitting_apps: user_rating_count user_rating_count_current_version average_user_rating
# primary_genre genres app_store_category conten_advisory_rating 
#gambling specific , matched search terms

#-----
#self_exclusion_program: state(jurisdiction)

