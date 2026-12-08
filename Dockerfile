FROM rocker/verse

RUN R -e "install.packages(c('tidyverse', 'ggplot2', 'knitr', 'broom', 'car', 'dplyr', 'scales'), repos='https://cloud.r-project.org')"

