# Clean city labels (removes stray spaces that can affect labels)
# Clean city labels
df$City <- factor(trimws(as.character(df$City)))

# Define colours for the cities
city_colors <- c(
  "#D9F0D3",
  "#A6DBA0",
  "#5AAE61",
  "#1B7837",
  "#00441B"
)

# Create plots folder if it doesn't exist
if (!dir.exists("plots")) {
  dir.create("plots")
}

# Save boxplot as PNG
png(
  filename = file.path("plots", "boxplot.png"),
  width = 1200,
  height = 800,
  res = 120
)

boxplot(
  SpendingScore ~ City,
  data = df,
  main = "Spending Score by City",
  xlab = "City",
  ylab = "Spending Score",
  col = city_colors,
  border = "darkgreen",
  las = 1,
  cex.axis = 0.8,
  cex.lab = 1.1,
  outline = TRUE
)

dev.off() 
