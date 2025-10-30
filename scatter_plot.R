# R script to create a scatter plot and save it to a file with a random name

# Load required library (usually comes with base R)
library(stats)

# Generate random data
set.seed(42)  # For reproducible results
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 19,  # Solid circles
     col = rgb(0, 0, 1, alpha = 0.6))  # Semi-transparent blue points
grid()  # Add grid lines
dev.off()  # Close the graphics device

cat("Scatter plot saved to:", random_name, "\n")