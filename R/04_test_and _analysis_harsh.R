# Test and Analysis

#Define RQ _
#Define Null Hypothesis H0_
#Define Alternate Hypothesis Ha_

df <- df_mean          #Called df_mean from previous split

#Pairwise Wilcox Test
# Clean the relevant columns
df$City <- factor(trimws(as.character(df$City)))
df$SpendingScore <- as.numeric(df$SpendingScore)

# Pairwise Wilcoxon rank-sum tests with Holm correction
test_results<- pairwise.wilcox.test(
  x = df$SpendingScore,
  g = df$City,
  p.adjust.method = "holm",
  paired = FALSE,
  exact = FALSE,
  correct = TRUE
)

#From the adjusted comparison table , 
#None of the city pairs is statistically significant at the 5% level,
#since all Holm-adjusted p-values exceed 0.05.
#We fail to reject Null Hypothesis

print(test_results)

# Extract valid adjusted p-values (ignore empty matrix cells)
p_values <- test_results$p.value
p_values <- p_values[!is.na(p_values)]

alpha <- 0.05

# Assess the results and print a conclusion
if (length(p_values) == 0) {
  cat("\nNo valid p-values are available for assessment.\n")
} else if (all(p_values > alpha)) {
  cat(
    "\nAll Holm-adjusted p-values are greater than 0.05.",
    "\nWe fail to reject the null hypothesis for every city pair.",
    "\nNo statistically significant pairwise differences in",
    "spending score distributions were detected.\n"
  )
} else {
  cat(
    "\nWe reject the null hypothesis for",
    sum(p_values <= alpha), "city pair(s).",
    "\nThese pairs have Holm-adjusted p-values at or below 0.05.\n"
  )
}