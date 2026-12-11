#Cross tabulation - Devika

View(df) #reviewing dataset
print("The columns of this dataset:")
colnames(df)

#After assessing the column names we have decided to do further analysis on
#spending score and city 

#Create a new table 

prop.table(table(df$City, df$SpendingScoreRange), margin = 1) # 

#After assessing the proportion, we have decided to do a comparison of mean
# across cities over spending score

df_mean <- df[,c("Gender","City","Income_","SpendingScore","SpendingScoreRange")]

View(df_mean)

names(df_mean) <- trimws(names(df_mean))
df_mean$City <- trimws(as.character(df_mean$City))
df_mean$SpendingScoreRange <- trimws(as.character(df_mean$SpendingScoreRange))
df_mean$SpendingScoreRange <- gsub(" ", "", df_mean$SpendingScoreRange)   # remove spaces
df_mean$SpendingScoreRange <- gsub("–", "-", df_mean$SpendingScoreRange)  # en dash -> hyphen

# Fix the column order
df_mean$SpendingScoreRange <- factor(df_mean$SpendingScoreRange,
                                     levels = c("1-33", "34-66", "67-100"))

# Rows = cities, columns = spending-score ranges, values = counts
count_table <- table(CustomerCity = df_mean$City,
                     SpendingScoreRange = df_mean$SpendingScoreRange)

print(count_table)  #cross tabulation on identifying the Customer distribution across cities


#Spending score is the dependent variable here
#Plotting a histogram

names(df_mean) <- trimws(names(df_mean))

# Create the folder if it doesn't already exist
output_dir <- "plots"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

# Open the PNG device inside that folder
png(file.path(output_dir, "histogram.png"),  width = 1200,
    height = 800,
    res = 120)

# Plot histogram
hist(
  df_mean$SpendingScore,
  breaks = seq(0, 100, by = 10),
  include.lowest = TRUE,
  main = "Distribution of Spending Score",
  xlab = "Spending Score",
  ylab = "Number of Customers",
  col = "skyblue",
  border = "white",
  xlim = c(0, 100)
)

# Remove missing or non-finite scores
scores <- df_mean$SpendingScore[is.finite(df_mean$SpendingScore)]

# Estimate the distribution curve
spending_density <- density(scores, from = 0, to = 100)

# Scale density to customer counts (histogram bin width = 10)
lines(
  spending_density$x,
  spending_density$y * length(scores) * 10,
  col = "gray",
  lwd = 2
)

dev.off()