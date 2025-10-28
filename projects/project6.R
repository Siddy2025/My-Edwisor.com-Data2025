#R programme to connect with public api
rm(list=ls())
setwd("C:/sample files ds")
devtools::install_github(("hrbrmstr/omdbapi"),force= TRUE)
library(omdbapi)
library(tidyverse)
search_by_title("avengers",type= NULL,year_of_release= NULL, page=1, api_key= omdb_api_key())








# R-programe to replace "bcz" with "because"
rm(list=ls())
vec= c("i have lot of cars bcz i love cars bcz","stay away bcz i dont bcz want","y bcz im calling u is bcz of u")
library(stringr)
df= data.frame(vec)
df$vec= str_replace_all(df$vec,"bcz","because")
