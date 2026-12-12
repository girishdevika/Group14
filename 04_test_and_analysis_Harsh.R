# Test and Analysis

#Define RQ _
#Define Null Hypothesis H0_
#Define Alternate Hypothesis Ha_

df <- df_mean          #Called df_mean from previous split

#Pairwise Wilcox Test
#The pairwise Wilcoxon rank-sum test is used to compare the SpendingScore distributions between different pairs of cities.
#Test is non-parametric and is suitable for comparing two independent groups.

#Clean the relevant columns
#Data cleaning ensures that City is treated as a categorical variable and SpendingScore as a numerical variable.
#This helps ensure that the statistical test is performed correctly.
df$City <- factor(trimws(as.character(df$City)))
df$SpendingScore <- as.numeric(df$SpendingScore)

#Pairwise Wilcoxon rank-sum tests with Holm correction
#Holm adjustment is applied to account for multiple comparisons as it helps control the overall probability of making a Type I error (rejecting a true null hypothesis)
test_results<- pairwise.wilcox.test(
  x = df$SpendingScore,
  g = df$City,
  p.adjust.method = "holm",
  paired = FALSE,
  exact = FALSE,
  correct = TRUE
)

#The significance level is set at 5%.
#Adjusted p-values are compared with 0.05 to determine whether the differences between city pairs are significant.
#From the adjusted comparison table, none of the city pairs is statistically significant at the 5% level,
#since all Holm-adjusted p-values exceed 0.05.
#We fail to reject Null Hypothesis

print(test_results)

#Extracting valid adjusted p-values (ignore empty matrix cells)
#Adjusted p-values are extracted from the test results.
#Missing values are removed because they represent comparisons that are not available in the comparison matrix.
p_values <- test_results$p.value
p_values <- p_values[!is.na(p_values)]

alpha <- 0.05

# Assess the results and print a conclusion
#The final decision is based on comparing Holm-adjusted p-values with the chosen significance level.
#It helps summarise whether statistically significant differences in SpendingScore distributions exist between cities.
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