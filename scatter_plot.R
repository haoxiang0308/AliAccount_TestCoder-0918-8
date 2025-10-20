# R script to create a scatter plot and save it with a random filename

# Load required library
library(ggplot2)

# Generate sample data
set.seed(123)  # For reproducible results
x <- rnorm(100)
y <- 2*x + rnorm(100, sd=0.5)
data <- data.frame(x = x, y = y)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("/workspace/plot_", random_string, ".png")

# Create the scatter plot
p <- ggplot(data, aes(x = x, y = y)) +
  geom_point() +
  labs(title = "Scatter Plot", x = "X Values", y = "Y Values") +
  theme_minimal()

# Save the plot
ggsave(filename, plot = p, width = 8, height = 6)

cat("Scatter plot saved as:", filename, "\n")