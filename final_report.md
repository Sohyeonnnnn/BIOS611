# Characteristics of Quit Gambling Apps

## Introduction

Gambling encompasses a range of activities, including casino games, sports batting, and lotteries. 
These activities take place both offline and online, and in both legal and illegal markets [1]. 
Gambling is now legal in more than 80% of countries worldwide. The global industry is growing rapidly, driven by online platforms
and mobile apps that make gambling easy to access. Consumer net losses are projected to reach 
nearly US$700 billion by 2028.[2] Problematic gambling and gambling disorders can lead to serious health and social 
costs on individuals and society. An estimated 80 million adults worldwide currently experience gambling disorder or problematic gambling. [2]

Mobile apps can be a helpful way to support people who want to quit gambling due to easy 
accessibility. However, little is known about the quit-gambling apps and their characteristics. 

## Data Source
This study used open data on gambling harm produced by Betttr LLC, one of the maker of a gambling recovery app was used. 
Especially, this study used the quit-gambling apps dataset, which was pulled from the Apple iTunes Search API, for the U.S. iOS App Store at 2026-09-20. 

**Table 1. Distribution of quit gambling apps by primary genre**

|Primary genre    | Number of apps| Percentage (%)|
|:----------------|--------------:|--------------:|
|Health & Fitness |             53|           49.5|
|Games            |             21|           19.6|
|Lifestyle        |             13|           12.1|
|Utilities        |              9|            8.4|
|Productivity     |              6|            5.6|
|Medical          |              4|            3.7|
|Finance          |              1|            0.9|
|Total            |            107|          100.0|

Currently, there are 107 quit-gambling apps on the iOS app store. Among 107 apps, almost
half of apps (49.5 %) were classified as Health & Fitness as their primary genre. 
Games (19.6 %), lifestyle (12.1 %), and utilities follow.


## 2. Differences of Gambling Specificity and App Store Category

### 1) Gambling Specificity

![Figure 1](figures/Primary_genre_gambling_specific.png)

Among 107 apps, 63 apps were classified as gambling specific (58.9 %).
However, gambling specific differed by primary genre. More than 80% of Health & Fitness and 
Utilities apps were gambling specific, as were more than 50% of Lifestyle and Productivity apps. 
However, none of the Games or Medical apps were gambling specific 


### 2) App Store Category

![Figure 2](figures/Primary_genre_category.png)

Interestingly, the app store category showed a different pattern. 
100% of Games apps fell into the gambling product category. Almost 90% of Health & Fitness apps (90.6 %) and 
Utlities (88.9%) were categorized as harm reduction, followed by Lifestyle (76.9%) and Productivity (50.0%). 

## 3. User Ratings

User ratings may indicate how helpful users found the apps for quitting gambling. 
The following figures show the distribution of user ratings within each factor. 

### 1) By Primary Genre
![Figure 3](figures/genre_rating_p.png) 

Although median rating were generally high across genres, but the variability in ratings differed notably. 
Health & Fitness, the most common primary genre, showed the widest distribution of ratings, with substantially lower mean than median. 
Games and Lifestyles apps generally had high ratings concentrated within a narrower range. Utilities and Productivity apps showed 
relatively lower mean ratings and greater variability than Games and Lifestyle apps. 

### 2) By App Store Category

![Figure 4](figures/cat_rating_p.png)

Although harm reduction apps and gambling products had similar median ratings, harm reduction apps had substantially lower mean ratings
and greater variability. In contrast, gambling products and non gambling apps consistently showed high rating with relatively narrow distributions. 
These findings suggest greater heterogeneity in user ratings among harm-reduction apps. 

### 3) By Gambling Specificity

![Figure 5](figures/gam_spec_rating_p.png) 

Higher median rating for the gambling specific apps, but the range of the user rating is much more 
wider in the gambling specific apps (2 to 5). In contrast, non-gambling specificity apps were the range of 4-5.
To examine whether these differences persisted after accountnig for app store cateogry or primary genre, I fitted linear regression models. 


### 4) Associations between gamblic specificity and user ratings 

- Linear Regression Analysis

![Figure 6](figures/coefficient_plot.png)

In model 1, unadjsuted model, compared to the non-gambling specific apps, gambling specific apps showed lower ratings.
In model 2, adjusted for app store category, the direction of association reversed, and the gambling specific app had higher ratings.
In model 3, adjusted for primary genre, gambling specific apps had lower ratings.  
In model 2 and 3, associations were not statistically significant. 


- Model Diagnostics

```
Model 2: Multicollinearity assessment
                       GVIF Df GVIF^(1/(2*Df))
gambling_specific  4.728972  1        2.174620
app_store_category 4.728972  3        1.295571

Model 3: Multicollinearity assessment
                      GVIF Df GVIF^(1/(2*Df))
gambling_specific 2.002436  1        1.415075
primary_genre     2.002436  6        1.059571

Model 4: Complete aliasing
Model :
average_user_rating ~ gambling_specific + primary_genre + app_store_category

Complete :
                        (Intercept) gambling_specificY primary_genreFinance
app_store_categoryother  1           0                  0                  
                        primary_genreGames primary_genreLifestyle
app_store_categoryother -1                  0                    
                        primary_genreMedical primary_genreProductivity
app_store_categoryother  0                    0                       
                        primary_genreUtilities app_store_categoryharm-reduction
app_store_categoryother  0                     -1                              
                        app_store_categorynot-gambling
app_store_categoryother -1                            

```
Multicollinearity was assessed to check whether two covariates (app store category, and primary genre) were
highly correlated. Model 4, which adjusted for both covariates, was excluded because of problematic multicollinearity between them. 

## Conclusion

This study found out substantial variation in gambling specificity, app category, genre and 
user ratings among apps identified through searches for gambling recovery. Gambling products were also 
present in the dataset. It is difficult to tell if those apps are for gambling activity or for quit gambling. 
This highlights the importance of clearly distinguishing harm reduction apps from gambling products and make categories more clearly. 
More accurate app classification and improved search functionality may help individuals who want to quit gambling find appropriate recovery resources. 
Further are needed to improve the accessibility, quality, and actual affect of quit-gambling apps so that they can encourage 
engagement with gambling recovery and treatment services. 

## References
[1]Hautamäki, S., Marionneau, V., Castrén, S., Palomäki, J., Raisamo, S., 
Lintonen, T., ... & Latvala, T. (2025). Methodologies and estimates of social 
costs of gambling: A scoping review. Social Science & Medicine, 371, 117940.

[2]Wardle, H., Degenhardt, L., Marionneau, V., Reith, G., Livingstone, C., Sparrow, M., ... & Saxena, S. (2024). The lancet public health commission on gambling. The Lancet Public Health, 9(11), e950-e994.