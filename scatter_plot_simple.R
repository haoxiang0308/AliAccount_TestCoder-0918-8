# R script to create a scatter plot using base R and save it with a random filename

# Generate some sample data
x <- mtcars$wt
y <- mtcars$mpg

# Create a scatter plot using base R
plot(x, y, 
     main = "Scatter Plot: Weight vs MPG",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles per Gallon",
     pch = 19,  # solid circles
     col = "blue")

# Add a regression line
abline(lm(y ~ x), col = "red", lwd = 2)

# Generate a random filename
random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("/workspace/scatter_", random_string, ".png")

# Save the plot as PNG
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot: Weight vs MPG",
     xlab = "Weight (1000 lbs)",
     ylab = "Miles per Gallon",
     pch = 19,  # solid circles
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

# Print the filename
cat("Scatter plot saved as:", filename, "\n")