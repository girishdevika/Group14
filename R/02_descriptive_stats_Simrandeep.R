#Descriptive Statistics by Simrandeep Kaur Grewal

#Descriptive statistics are used to summarise and understand the main characteristics of a dataset.
#They help to identify the central tendency, spread and distribution of numerical variables.
#In this analysis, we will examine Income, CreditScore and SpendingScore.
#We will also analyse the distribution of individuals based on Gender, City, Age and Income.

#Loading tibble package
#The tibble package is used to provide a more readable and convenient way to display datasets.
#The glimpse() function is used to view the structure of the dataset.
library(tibble)      
print(glimpse(df))   #to display concise display of the dataset, including the column names, data types and sample data

#To display summary of Income, including mean, median, minimum, maximum, first quadrant and third quadrant
summary(df$Income) 
#To calculate standard deviatioin of Income variable
sd(df$Income)      

#To display summary of CreditScore, including mean, median, minimum, maximum, first quadrant, third quadrant
summary(df$CreditScore) 
#To calculate standard deviation of CreditScore variable
sd(df$CreditScore)  

#To display summary of SpendingScore, including mean, median, minimum, maximum, first quadrant, third quadrant
summary(df$SpendingScore) 
#To calculate standard deviation of SpendingScore
sd(df$SpendingScore) 

#To calculate and display the proportion of individuals in each city within each gender group
print(prop.table(table(df$Gender, df$City),margin=1))  

#To create age groups: 1 = 30 or below, 2 = 31–60, 3 = above 60
df$AgeRange <- ifelse(df$Age <= 30, "1",
                      ifelse(df$Age <= 60, "2", "3")) 

#To calculate the row-wise proportions of age groups within each gender
prop.table(table(df$Gender, df$AgeRange), margin = 1) 

#To categorise SpendingScore into three ranges: 1-30, 31-60 and 61-100
df$SpendingScoreRange <-ifelse(df$SpendingScore <=33,"1-33",
                               ifelse(df$SpendingScore <=66,"34-66", "67-100"))

#To calculate the row-wise proportions of spending score ranges within each gender
prop.table(table(df$Gender, df$SpendingScoreRange),margin=1) 

#To remove decimal points and keeps only the integer part of each value without rounding
df$Income_<- trunc(df$Income) 

#To group income into five categories based on income ranges
df$IncomeRange <-ifelse(df$Income_<= 200000, '1',
                        ifelse(df$Income_<= 400000, "2",
                               ifelse(df$Income_<= 600000, "3", 
                                      ifelse(df$Income_<= 800000, "4", "5") ))) 

#To calculate the proportion of each income group across different cities
prop.table(table(df$IncomeRange, df$City),margin = 1)

#To calculate the proportion of each income group across different spendingscore range
prop.table(table(df$IncomeRange, df$SpendingScoreRange), margin = 1) 