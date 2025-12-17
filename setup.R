
# About this script ----------------------------------------------
# Purpose: Ebola outbreak analysis
# Author: Your name
# Date: Today's date

# https://tutorials.appliedepi.org/app/tutorial06_en

# It is strongly recommend organizing your work within an R Project. In this way, the “paths” to your data files will not break when used on different computers.

# Create a new R Project:
#  File → New Project → New Directory and choose a storage location
# Choose a meaningful name like epi-r-handbook-tutorial-06
# Use this project when working on the tutorial in RStudio

# (Optional) Install renv for New Project
install.packages("renv") # install renv if you need it; run once

# Initialize renv for New Project
renv::init() # run once per R project
# There may be a prompt in your Console saying Do you want to proceed? [y/N]:. Type y and press enter.

# Run renv::status() to check that things are working. You should get a message like: No issues found -- the project is in a consistent state.
renv::status()

# install Required Packages
# Command will automatically install R packages if they are not already installed, and load them for use.

install.packages("pacman")

pacman::p_load(
  rio,            # for importing/exporting data
  here,           # for relative file paths
  janitor,        # for cleaning and tabulating data
  epikit,         # epidemiological tools
  ggrepel,        # non-overlapping plot labels
  ggExtra,        # extra ggplot2 features
  scales,         # axis scaling/formatting
  ggpubr,         # ggplot2 for publication
  gghighlight,    # highlight plot data
  RColorBrewer,   # color palettes
  cowplot,        # plot arrangement
  tidyverse, # for data management and visualization. Includes dplyr, ggplot2, & other data analysis & mngt packages.
  usethis # Connect a local repo with GitHub #https://usethis.r-lib.org/reference/use_github.html
)

# Run renv:snapshot() for good measure to update your project dependencies renv.lock file. You only need to run snapshot() after you install and use new packages for your project. You can use renv::restore() to reload from your lockfile state. This make it easy to share your project.
renv::snapshot() # it should say "The lockfile is already up to date."

# Create a data folder  ----------------------------------------------
# Create a data folder if there isn't one
# if (!dir.exists("data")) {
# dir.create("data")
# }

# Download the course .rds file into data folder from the internet
# download.file(
 # "https://fileserve.appliedepi.org/courses/tutorial_data/linelist.rds",
 # "data/linelist.rds",
 # mode = "wb"
# )

# Import data ----------------------------------------------
# The here() function, from the {here} package, creates the file path which automatically adjusts to whichever computer used
# The import() function, from the {rio} package, imports the data into R - no matter if it is .csv, .xlsx, .rds, etc.
# The <- assignment operator stores the imported dataset in R as the object linelist_raw for later reference
# Load the data with rio::import and here::here as instructed
linelist <- import(here("data", "linelist.rds")) # imports the file “linelist.rds”, which is located in the "Epi Handbook Tutorial 06 project’s"  “data” folder.

# Open linelist in data viewer
View(linelist) # opens up linelist in RStudio data viewer

# Build a plot ----------------------------------------------
# familiarize yourself with the pipe operator (%>%) from our “Data cleaning” tutorial (https://www.appliedepi.org/tutorial/), data can also be piped into a ggplot command using a pipe:
ggplot(data = linelist) # specify the data frame (R’s word for a dataset) to use, by placing the data = argument inside the parentheses. data frame is called linelist

linelist %>% #use pipe operator (%>%) to pipe data into a ggplot command 
  ggplot()

ggplot(data = linelist)

# Map columns to “aesthetics” ----------------------------------------------
#  Specify which columns we want on the X-axis and on the Y-axis ie. designated our axes.
# mapping = aes() is the second argument of ggplot()
#  you must provide the values to it within the aes() function.
# Note: You may see aes() written without the mapping = prefix. As with any R function, argument names can be dropped if the arguments are written in the order expected by the function. The default Y-axis label interval is 20
ggplot(data = linelist,
       mapping = aes(x = age_years, y = ht_cm))

# visualize the data by “adding geometry” to the plot ----------------------------------------------
# Use the + symbol to add geom_() commands after the close of the ggplot() parentheses
# “plus” symbol connects the geom_() lines (such as such as geom_point()) to a ggplot() command. In some ways, it is like the %>% pipe operator.
# Note the warning message that it is dropping rows with missing age or weight values from the plot.
ggplot(data = linelist, mapping = aes(x = age_years, y = wt_kg))+
  geom_point()

# add a geom_point to show age distribution by district.
# Note: All geom functions follow the common format of geom_XXXX(), where XXXX is a type of geometry. For example, geom_line() for lines, geom_bar() for bar plots.
ggplot(data = linelist, mapping = aes(x = district, y = age_years)) +
  geom_point()

# replace geom_point() with geom_histogram(), to show the distribution of the continuous variable age
# note: This code does not use best practice spacing.
ggplot(data = linelist, mapping = aes(x = age)) + 
geom_histogram()

# recommended more vertical coding spacing approach to improve readability
ggplot(
  data = linelist,    # use case linelist
  mapping = aes(      # make aesthetic mappings for all geoms
    x = age_years,    # assign x-axis to age column
    y = ht_cm)) +     # assign y-axis to height
  geom_point()          # display data as points

# Quiz: what symbol is used to link layers together in a ggplot command?
# Answer: the + symbol is used to link layers in ggplot.

# Static aesthetic assignments  ----------------------------------------------
# aesthetic is assigned to a single, unchanging value (can be character, numeric, etc)
# assignment must occur outside the mapping = aes() argument. It occurs with the geom_point() function.
# Note: When we map to a character value such as the color orange, we need to use quotation marks ("orange")
ggplot(
  data = linelist,    # use case linelist
  mapping = aes(      # make aesthetic mappings for all geoms
    x = age_years,    # assign x-axis to age column
    y = ht_cm)) +     # assign y-axis to height
  geom_point(color = "orange")  # geom_point displays data as points, color =  assigns the value "orange" to aesthetic of the points

# Dynamic aesthetic assignments   ----------------------------------------------
# results in the aesthetic display being dynamic - potentially different for every observation in the data
# The assignment is made to a column name, without quotes
# The assignment is written within the mapping = aes() argument of the ggplot()
# when we are mapping an aesthetic to a column name we do not use quotation marks
ggplot(
  data = linelist,  # use case linelist
  mapping = aes(    # make aesthetic mappings for all geoms
    x = age_years,  # assign x-axis to age column
    y = ht_cm,      # assign y-axis to height
    color = sex)) + # assign color to the column sex.
  geom_point()

# Code  with fill aesthetic of the histogram determined by sex.
ggplot(
  data = linelist,
  mapping = aes( 
  x = age_years, 
  fill = sex)) +
  geom_histogram()

# Points and shapes
# shape is assigned to the column sex, and the color to case_def. Note the two legends that appear on the right.
ggplot(
  data = linelist,
  mapping = aes(
    x = age_years,
    y = wt_kg,
    shape = sex,      # shape by sex
    color = case_def)) +  # color by case definition
  geom_point(
    size = 3,              # all points are size 3
    alpha = 0.3)           # all points are mostly transparent

# points are all assigned to shape 21 - the circle with both an exterior color and an interior fill
# color is assigned as “black” and the fill to the column case_def
ggplot(
  data = linelist,
  mapping = aes(
    x = age_years,
    y = wt_kg,
    fill = case_def)) +  # interior fill of points by case definition
  geom_point(
    shape = 21,            # all points are circles that can be filled
    color = "black",       # all points have black outline
    size = 3,              # all points are size 3
    alpha = 0.3)           # all points are mostly transparent



