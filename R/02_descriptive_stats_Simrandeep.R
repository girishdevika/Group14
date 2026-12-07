#Descriptive Statistics

library(tibble)      #to load tibble package
print(glimpse(df))   #to display concise display of the dataset, including the column names, data types and sample data

summary(df$Income) #displaying summary of Income, including mean, median, minimum, maximum, first quadrant and third quadrant
sd(df$Income)      #calculates standard deviatioin of income variable
summary(df$CreditScore) #displaying summary of CreditScore, including mean, median, minimum, maximum, first quadrant, third quadrant
sd(df$CreditScore)  #calculates standard deviation of CreditScore variable
summary(df$SpendingScore) #displaying summary of SpendingScore, including mean, median, minimum, maximum, first quadrant, third quadrant
sd(df$SpendingScore) #calculates standard deviation of SpendingScore


print(prop.table(table(df$Gender, df$City),margin=1))  # Calculates and displays the proportion of individuals in each city within each gender group

df$AgeRange <- ifelse(df$Age <= 30, "1",
                      ifelse(df$Age <= 60, "2", "3")) # Creates age groups: 1 = 30 or below, 2 = 31–60, 3 = above 60
prop.table(table(df$Gender, df$AgeRange), margin = 1) # Calculates the row-wise proportions of age groups within each gender

df$SpendingScoreRange <-ifelse(df$SpendingScore <=33,"1-33",
                               ifelse(df$SpendingScore <=66,"34-66", "67-100")) # Categorises SpendingScore into three ranges: 1-30, 31-60 and 61-100
prop.table(table(df$Gender, df$SpendingScoreRange),margin=1) # Calculates the row-wise proportions of spending score ranges within each gender

df$Income_<- trunc(df$Income) # Removes decimal points and keeps only the integer part of each value without rounding
df$IncomeRange <-ifelse(df$Income_<= 200000, '1',
                        ifelse(df$Income_<= 400000, "2",
                               ifelse(df$Income_<= 600000, "3", 
                                      ifelse(df$Income_<= 800000, "4", "5") ))) # Groups income into five categories based on income ranges
prop.table(table(df$IncomeRange, df$City),margin = 1) # Calculates the proportion of each income group across different cities

prop.table(table(df$IncomeRange, df$SpendingScoreRange), margin = 1) # Calculates the proportion of each income group across different spendingscore range