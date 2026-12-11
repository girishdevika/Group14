# main.R - runs all analysis scripts in order

# Run from the project root. With an .Rproj file or the here package,
# paths resolve automatically.
# main.R - project root, outside R/
# Working directory must be the project root (check with getwd())

scripts <- c(
  "01_data_loading_Daljit.R",
  "02_descriptive_stats_Simrandeep.R",
  "03_cross_tabulation_compute_Devika.R",
  "04_test_and_analysis_Harsh.R",
  "05_box_plot_Rohan.R"
)

for (s in scripts) {
  cat("\n--- Running:", s, "---\n")
  source(file.path("R", s), echo = TRUE)
}

cat("\nAll scripts completed.\n")