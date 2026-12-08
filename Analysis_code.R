library(tidyverse)

df <- read_csv("quit-gambling-apps.csv")

head(df, 10)

library(ggplot2)

# checking genre
genre_table <- df %>% group_by(primary_genre) %>% 
  tally() %>% arrange(desc(n)) %>%
  mutate(Percentage = round(n/sum (n)*100, 1)) %>%
  bind_rows(
    tibble(
      primary_genre = "Total",
      n = nrow(df),
      Percentage = 100
    )
  )


knitr::kable(
  genre_table,
  format = "pipe",
  col.names = c("Primary genre", "Number of apps", "Percentage (%)")
) %>%
  writeLines("results/genre_table.md")


#Total in 107 apps: 7 different primary genre

#Differences of gambling specific and app store category


plot_df_gambling <- df %>%
  ungroup() %>%
  count(primary_genre, gambling_specific, name = "n_apps") %>%
  group_by(primary_genre) %>%
  mutate(
    total_n = sum(n_apps),
    percentage = n_apps / total_n
  ) %>%
  ungroup()

genre_gambling_p <- ggplot(plot_df_gambling, aes(
  x = primary_genre,
  y = percentage,
  fill = factor(gambling_specific, levels = c("Y", "N"))
)) +
  geom_col(position = position_stack(reverse = TRUE)) +
  
  geom_text(
    aes(label = scales::percent(percentage, accuracy = 0.1)),
    position = position_stack(vjust = 0.5, reverse = TRUE),
    size = 3.5,
    color = "black"
  ) +
  
  geom_text(
    data = plot_df_gambling %>%
      distinct(primary_genre, total_n),
    aes(
      x = primary_genre,
      y = 1.03,
      label = paste0("n = ", total_n)
    ),
    inherit.aes = FALSE,
    hjust = 0,
    size = 3.5
  ) +
  
  coord_flip(clip = "off") +
  
  scale_x_discrete(
    limits = df %>%
      group_by(primary_genre) %>%
      tally() %>%
      arrange(n) %>%
      pull(primary_genre) %>%
      as.character()
  ) +
  
  scale_y_continuous(
    labels = scales::label_percent(),
    breaks = seq(0, 1, 0.25),
    expand = expansion(mult = c(0, 0.15))
  ) +
  
  scale_fill_manual(values = c(
    "#56B4E9",
    "#E69F00"
  )) +
  
  labs(
    title = "Percentage of gambling-specific apps within each primary genre",
    x = NULL,
    y = "Percentage of apps",
    fill = "Gambling-specific"
  ) +
  
  theme_minimal()


ggsave(
  filename = "figures/Primary_genre_gambling_specific.png",
  plot = genre_gambling_p,
  width = 12,
  height = 8,
  units = "in"
)

plot_df <- df %>%
  ungroup() %>%
  count(primary_genre, app_store_category, name = "n_apps") %>%
  group_by(primary_genre) %>%
  mutate(
    total_n = sum(n_apps),
    percentage = n_apps / total_n
  ) %>%
  ungroup()

#check 
plot_df %>%
  distinct(primary_genre, total_n) %>%
  arrange(desc(total_n))

primary_genre_category_p <- ggplot(plot_df, aes(
  x = primary_genre, 
  y = percentage,
  fill = app_store_category
)) + 
  geom_col(position = position_stack(reverse = TRUE)) +
  geom_text(
    aes(label = scales::percent(percentage, accuracy = 0.1)),
    position = position_fill(vjust = 0.5, reverse = TRUE),
    size =3.5,
    color = "black"
  ) +
  geom_text(
    data = df %>% group_by(primary_genre) %>% tally() %>% ungroup(),
    aes(
      x = primary_genre, 
      y = 1.03, 
      label = paste0("n = ", n)
    ), 
    inherit.aes = FALSE,
    hjust = 0, 
    size = 3.5
  ) +
  coord_flip(clip = "off") + 
  scale_x_discrete(
    limits = df %>%
      group_by(primary_genre) %>%
      tally() %>%
      arrange(n) %>%
      pull(primary_genre) %>%
      as.character()
  ) +
  scale_y_continuous(labels = scales::label_percent(),
                     breaks = seq(0, 1, 0.25),
                     expand = expansion(mult = c(0, 0.15))) + 
  scale_fill_manual(values = c(
    "gambling-product" = "#D55E00",
    "harm-reduction" = "#009E73",
    "not-gambling" = "#56B4E9",
    "other" = "#CC79A7"
  )) +
  labs(
    title = "Percentage of app categories within each primary genre", 
    x = NULL,
    y = "Percentage of apps",
    fill = "App store category"
  ) + 
  theme_minimal()

ggsave(
  filename = "figures/Primary_genre_category.png",
  plot = primary_genre_category_p,
  width = 12,
  height = 8,
  units = "in"
)

## User rating
#is.na(df$average_user_rating): No NA for average user rating

#1. Genre
genre_n <- df %>%
  group_by(primary_genre) %>%
  tally() %>%
  arrange(n) %>%
  ungroup()

genre_rating_p <- ggplot(df, aes(
  x = primary_genre,
  y = average_user_rating
)) + 
  geom_boxplot(
    fill = "#56B",
    alpha = 0.5, 
    width = 0.6
  ) +
  coord_flip() + 
  scale_x_discrete(
    limits = genre_n$primary_genre,
    labels = paste0(
      genre_n$primary_genre, 
      "\n(n = ", genre_n$n, ")"
    )
  )+
  stat_summary(
    fun = mean,
    geom = "point",
    shape = 18,
    size = 3.5,
    color = "#D55E00"
  ) +
  
  scale_y_continuous(breaks = seq(0, 5, 1)) + 
  labs(
    title = "Distribution of average user ratings by primary genre",
    subtitle = "Orange diamonds indicate mean of ratings",
    x = NULL, 
    y = "Average user rating"
  ) + 
  theme_minimal()

ggsave(
  filename = "figures/genre_rating_p.png",
  plot = genre_rating_p,
  width = 12,
  height = 8,
  units = "in"
)

#2. Category 
app_store_category_n <- df %>%
  group_by(app_store_category) %>%
  tally() %>%
  arrange(n) %>%
  ungroup()

cat_rating_p <- ggplot(df, aes(
  x = app_store_category,
  y = average_user_rating
)) + 
  geom_boxplot(
    fill = "#56B",
    alpha = 0.5, 
    width = 0.6
  ) +
  coord_flip() + 
  scale_x_discrete(
    limits = app_store_category_n$app_store_category,
    labels = paste0(
      app_store_category_n$app_store_category, 
      "\n(n = ", app_store_category_n$n, ")"
    )
  )+
  stat_summary(
    fun = mean,
    geom = "point",
    shape = 18,
    size = 3.5,
    color = "#D55E00"
  ) +
  
  scale_y_continuous(breaks = seq(0, 5, 1)) + 
  labs(
    title = "Distribution of average user ratings by app store category",
    subtitle = "Orange diamonds indicate mean of ratings",
    x = NULL, 
    y = "Average user rating"
  ) + 
  theme_minimal()

cat_rating_p

ggsave(
  filename = "figures/cat_rating_p.png",
  plot = cat_rating_p,
  width = 12,
  height = 8,
  units = "in"
)


#3. Gambling Specific 
gambling_specific_n <- df %>%
  group_by(gambling_specific) %>%
  tally() %>%
  arrange(n) %>%
  ungroup()


gam_spec_rating_p <- ggplot(df, aes(
  x = gambling_specific,
  y = average_user_rating
)) + 
  geom_boxplot(
    fill = "#56B",
    alpha = 0.5, 
    width = 0.6
  ) +
  coord_flip() + 
  scale_x_discrete(
    limits = gambling_specific_n$gambling_specific,
    labels = paste0(
      gambling_specific_n$gambling_specific, 
      "\n(n = ", gambling_specific_n$n, ")"
    )
  )+
  stat_summary(
    fun = mean,
    geom = "point",
    shape = 18,
    size = 3.5,
    color = "#D55E00"
  ) +
  
  scale_y_continuous(breaks = seq(0, 5, 1)) + 
  labs(
    title = "Distribution of average user ratings by gambling specific",
    subtitle = "Orange diamonds indicate mean of ratings",
    x = NULL, 
    y = "Average user rating"
  ) + 
  theme_minimal()

gam_spec_rating_p

ggsave(
  filename = "figures/gam_spec_rating_p.png",
  plot = gam_spec_rating_p,
  width = 12,
  height = 8,
  units = "in"
)

##### Linear regression

df <- df %>% 
  mutate(
    gambling_specific = relevel(
      factor(gambling_specific), ref = "N"
    ),
    app_store_category = relevel(
      factor(app_store_category), ref = "gambling-product"
    ),
    primary_genre = relevel(
      factor(primary_genre), ref = "Health & Fitness"
    )
  )


model1 <- glm(average_user_rating ~ gambling_specific, data = df)
model2 <- glm(average_user_rating ~ gambling_specific + app_store_category, data = df)
model3 <- glm(average_user_rating ~ gambling_specific + primary_genre, data = df)
model4 <- glm(average_user_rating ~ gambling_specific + primary_genre + app_store_category, data = df)


library(car)
car::vif(model2)
car::vif(model3)
alias(model4)
#model 4 excluded... 

capture.output(
  cat("Model 2: Multicollinearity assessment\n"),
  print(car::vif(model2)),
  
  cat("\nModel 3: Multicollinearity assessment\n"),
  print(car::vif(model3)),
  
  cat("\nModel 4: Complete aliasing\n"),
  print(alias(model4)),
  
  file = "results/model_diagnostics.txt"
)


library(broom)
library(dplyr)

results <- bind_rows(
  tidy(model1, conf.int = TRUE) %>%
    mutate(model = "Model 1: Unadjusted"),
  tidy(model2, conf.int = TRUE) %>%
    mutate(model = "Model 2: Adjusted for app store category"),
  tidy(model3, conf.int = TRUE) %>%
    mutate(model = "Model 3: Adjusted for primary genre")
) %>%
  filter(term == "gambling_specificY")

results

coef_p <- ggplot(results, aes(x = model, y = estimate)) +
  geom_hline(
    yintercept = 0,
    linetype = "dashed",
    color = "gray50"
  ) +
  geom_pointrange(
    aes(ymin = conf.low, ymax = conf.high),
    color = "#929ACB",
    linewidth = 0.8,
    size = 0.8
  ) +
  coord_flip() +
  scale_x_discrete(limits = rev(results$model)) +
  labs(
    title = "Association between gambling specificity and user ratings",
    subtitle = "Reference: Non-gambling-specific apps",
    x = NULL,
    y = "Mean difference in user ratings (95% CI)"
  ) +
  theme_minimal() +
  theme(
    axis.text.y = element_text(size = 11),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )

coef_p

ggsave(
  "figures/coefficient_plot.png",
  plot = coef_p,
  width = 9,
  height = 4,
  dpi = 300
)
