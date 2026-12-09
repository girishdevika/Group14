
library(readr)
shopping_data <- read_csv("./data/Shopping_CustomerData.csv") #updated dataset path - 09/12
df<-shopping_data


names(df)[1] <- "ID"
names(df)[2] <- "Gender"
names(df)[3] <- "Age"
names(df)[4] <- "City"
names(df)[5] <- "Income"

View(df)

#on assessibng CustomerCityID is providing duplicate information of City
#dropping customercityID
df <- df[, -8] 


#check columns for missing values/null values 
missing_summary <- data.frame(
  Column = names(df),
  Missing_Count = sapply(df, function(x) {
    sum(is.na(x) | trimws(as.character(x)) == "")
  })
)

missing_summary$Missing_Percentage <- round(
  (missing_summary$Missing_Count / nrow(df)) * 100, 2
)

print(missing_summary)

# Create the common cleaned dataset
df_clean <- df

# Display cleaned dataset
print(df_clean)
