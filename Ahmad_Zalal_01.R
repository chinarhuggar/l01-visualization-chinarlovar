# L01-visualization ----
# Stat 301-1

# load packages and data --------------------------------------------------
library(tidyverse)

tinder_data <- read_csv("data/tinder_data.csv")
#if data doesn't pop up in environment, include in lib by running
data(mpg) 

glimpse(mpg)

# Exercises ---------------------------------------------------------------

# numeric: int/num quantitative something you can add
# character: chc/fcy qualitative think "string" word 
# character: any word/description/string 
# factor: string with pre-set levels

# Ex 2 

ggplot(mpg,aes(x = cty, y = hwy)) + 
  geom_point() 

ggsave("plots/hwy_vs_city_insufficient.png")

# Ex 3 plus some notes
# scatterplot language is y by x 

## overplotting can be solved with geom_jitter or alpha 
## cluster of points use alpha to change transparency
## smaller dataset with direct overlapping: use jitter

## cmd shift a can fix spacing issues
ggplot(mpg,aes(x = cty, y = hwy)) + 
#  geom_point(alpha = 0.25) + don't use both point and jitter together
  geom_jitter(width = .35, height = .35) +
  geom_smooth()

# alternate code
mpg |> # cmd shift m
  ggplot(aes(x = cty, y = hwy)) + 
  geom_point() +
  geom_smooth(aes(x = cty, y = hwy))

## ggplot is the "global" level (specify what you can in the global/overarching layer to not have to 
## repeat)
## geoms are "local" levels 

## adding color 
## ggplot(mpg,aes(x = cty, y = hwy)) + 
##  geom_point(color = "green") + 
##  geom_smooth() 
# variables go in aes 

#Ex 3 (final): 

ggplot(mpg, aes(x = cty, y = hwy, color = drv)) +
  geom_point(alpha = 0.5) +   
  labs(title = "Highway vs. City MPG, by Drive Type",
       x = "City MPG",
       y = "Highway MPG",
       color = "Drive Type") 

ggsave("plots/hwy_vs_city.png")

ggplot(mpg,aes(x = cty, y = hwy)) + 
  geom_point(color = "purple") +
  facet_wrap(~drv, ncol = 3, nrow = 3, scales = "free")

ggsave("plots/hwy_vs_city_w_drv.png")

#Ex 4:

#shape can only handle discrete variables

ggplot(mpg, aes(x = cty, y = hwy, color = displ)) + 
  geom_point() 
ggsave("plots/hwy_cty_color.png")

ggplot(mpg, aes(x = cty, y = hwy, size = displ)) + 
  geom_point() 
ggsave("plots/hwy_cty_size.png")

ggplot(mpg, aes(x = cty, y = hwy, shape = class)) + 
  geom_point() 
ggsave("plots/hwy_cty_shape.png")


#Ex 5: 

diamonds |>
ggplot(aes(x=carat)) +
  geom_histogram(fill = "skyblue",binwidth = .05) +
  labs(title = "Distribution Across Diamond Carat", y = NULL, caption = "Source: ggplot2 package") 

ggsave("plots/carat_diamonds_binwidth.png")

#Ex 6: 
  
diamonds |>
  ggplot(aes(x=carat, y = cut)) +
  geom_jitter()

#1
ggplot(diamonds, aes(x = cut, y = carat)) +
  geom_boxplot(fill = "skyblue", alpha = 0.35) +
  labs(title = "Relationship Between Carat and Cut", subtitle = "(Box)", x = "Cut", y = "Carat") 

ggsave("plots/bar_carat_cut.png")

#2 
ggplot(diamonds, aes(x = cut, y = carat)) +
  geom_jitter(color = "indianred2", width = .2) +
  labs(title = "Relationship Between Carat and Cut", subtitle = "(Jitter)", x = "Cut", y = "Carat") 

ggsave("plots/jitter_carat_cut.png")


#Ex 7: 

diamonds |> 
  ggplot(aes(x=cut, fill = carat > 0.7)) +
  geom_bar() +
  labs(fill = "Above 0.7 Carats", 
       title = "How Many Diamonds Are Above 0.7 Carats, Per Cut Class", 
       x = "Cut", y = "Count") 

ggsave("plots/above_0.7_carats.png")

# Case Study

# univariate
# bar plot of distribution of users who send messages 

tinder_data |> 
  filter(!is.na(user_gender)) |>
  ggplot(aes(x = user_gender,
             fill = messages_sent > 0)) + 
  geom_bar(position = "fill") + 
  labs(
    x = "Gender", 
    y = "Proportion", 
    title = "Proportion of Users who Sent Messages, by Gender",
    fill = "User Sent Messages?"
  ) +
  theme_bw()

#set horizontal adjust to .5 to change the title position using theme()
ggsave("plots/bar_gender_sent.png") 

#bivariate 

tinder_data |>
  ggplot(aes(x = messages_sent, y = messages_received)) +
  geom_point(alpha = 0.3) +
  geom_abline(color = "pink") +
  coord_fixed() +
  labs(title = "Rel. Btwn Messages Sent and Messages Received", 
       x = "Messages Sent", 
       y = "Messages Received") 

ggsave("plots/rel_btwn_sent_vs_received.png")


#multivariate 

tinder_data |>
  ggplot(aes(x=messages_sent, y = messages_received, color = user_gender)) +
  geom_point(alpha = 0.5) + 
  geom_abline(color = "purple4") + 
  coord_fixed() + 
  facet_wrap(~user_gender, ncol=3) +
  labs(title = "Messages Sent vs. Received, by Gender", 
       x = "Messages Sent", 
       y = "Messages Received", 
       color = "Gender") 

ggsave("plots/gender_sent_vs_received.png") 

#Extra Exercise: 

#stretched vertically
mpg |>
  ggplot(aes(x = hwy, y = class)) +
  geom_boxplot() +
  geom_jitter(alpha = 0.25) +
  theme_gdocs() +
  labs(x = "Highway MPG",
       y = "Vehicle Class")

ggsave("plots/vehicle_class_vs_hwy_mpg_gdocs_theme_stretched.png")

#identical

mpg |>
  ggplot(aes(x = hwy, y = class)) +
  geom_boxplot() +
  geom_jitter(alpha = 0.25) +
  theme_gdocs() +
  coord_fixed(ratio = 4) +
  labs(x = "Highway MPG",
       y = "Vehicle Class")

ggsave("plots/vehicle_class_vs_hwy_mpg_gdocs_theme_identical.png")