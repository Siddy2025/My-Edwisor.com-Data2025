rm(list=ls())
setwd("E:/kishorepython")
# load csv file in R programming
df=read.csv("IMDB_data.csv",header=T)[-2,]
#Extract unique and counts of GENRE and load in data frame along with index key
duc=data.frame(table(df$Genre),index=T)
#convert the required data types
df$imdbVotes=as.numeric(df$imdbVotes)
df$imdbRating=as.numeric(df$imdbRating)
#sort the genre by its name
df=df[order(df$Genre),]
#create a new variable whose value should be square of difference between 'imdbrating' &'imdbvotes'
for(i in 1:nrow(df)) {
  df$newcol= with(df,imdbRating-imdbVotes) {
    newcol= newcol*2
  }
}
 
 
  
    
  

