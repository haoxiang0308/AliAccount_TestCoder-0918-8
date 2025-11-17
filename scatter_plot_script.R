# R script to create a scatter plot and save it with a random filename

# Load required libraries
library(ggplot2)

# Generate some sample data (using mtcars dataset)
data(mtcars)

# Create a scatter plot
p <- ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(color = "blue", size = 3) +
  labs(title = "Scatter Plot: Weight vs MPG",
       x = "Weight (1000 lbs)",
       y = "Miles per Gallon") +
  theme_minimal()

# Generate a random filename
random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("/workspace/plot_", random_string, ".png")

# Save the plot
ggsave(filename, plot = p, width = 8, height = 6, dpi = 300)

# Print the filename
cat("Scatter plot saved as:", filename, "\n")