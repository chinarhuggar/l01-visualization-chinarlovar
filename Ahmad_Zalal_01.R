# L01-visualization ----
# Stat 301-1

# load packages and data --------------------------------------------------
library(tidyverse)

tinder_data <- read_csv("data/tinder_data.csv")

data(mpg) 

glimpse(mpg)

# Exercises ---------------------------------------------------------------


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

