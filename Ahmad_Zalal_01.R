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

# Ex 1 

# Ex 2 plus some notes
# Construct a scatterplot of `hwy` versus `cty` using the `mpg` dataset. What is the problem with this 
# plot? How could you improve it?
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

#Ex 4 

#shape can only handle discrete variables
ggplot(mpg, aes(x = cty, y = hwy, color = displ)) + 
  geom_point()

ggplot(mpg, aes(x = cty, y = hwy, size = displ)) + 
  geom_point()
# alt formatting 
ggplot(mpg, 
  aes(x =cty,
      y= hwy, 
      shape = cyl
      )
  ) +
  geom_smooth()


#Ex 5: 

diamonds |>
ggplot(aes(x=carat)) +
  geom_histogram(fill = "skyblue",binwidth = .05) +
  labs(y = NULL, caption = "Source: ggplot2 package") 

#Ex 6: 
  
diamonds |>
  ggplot(aes(x=carat, y = cut)) +
  geom_jitter()

#Ex 7: 

diamonds |> 
  ggplot(aes(x=cut, fill = carat > 0.7)) +
  geom_bar()

#Case Study

# bar plot of distribution of users who send messages 
p1 <- tinder_data |> 
  filter(!is.na(user_gender)) |>
  ggplot(aes(x = user_gender,
             fill = messages_sent > 0)) + 
  geom_bar(position = "fill") + 
  labs(
    x = "Gender", 
    y = "Proportion", 
    title = "Proportion of Users who Sent Messages, by Gender"
  ) +
  theme_bw()

  #set horizontal adjust to .5 to change the title position using theme()
ggsave("plots/bar_gender_sent.png", plot = p1)
