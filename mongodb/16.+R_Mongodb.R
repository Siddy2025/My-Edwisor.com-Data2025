# Remove all objects from R
rm(list = ls())

# Set working directory
setwd("G:/Analytics/Edwisor/Case Study/MarketingCampaign/MarketingCampaign")

##Connect database
library(RMongo)

# Connect to local mongo db from local machine
channel = mongoDbConnect("Edwisor", "localhost", 27017)

#Return list of tables avilable in database
print(dbShowCollections(channel))

# Extract data from collection
results = dbGetQuery(channel, "Titanic_Dataset", "{}", 0, 5)

# Extract data with condition
results = dbGetQuery(channel, "Titanic_Dataset", '{"Embarked": "S"}')

# Disconnect database
dbDisconnect(channel)

