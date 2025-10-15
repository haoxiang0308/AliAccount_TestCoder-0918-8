# R script for creating a bar chart with random data

# Generate random data for the bar chart
set.seed(123)  # for reproducible results
categories <- paste("Category", LETTERS[1:6])
values <- sample(10:100, 6, replace=TRUE)

# Create a colorful bar chart
bp <- barplot(values,
              names.arg = categories,
              main = "Random Data Bar Chart",
              xlab = "Categories",
              ylab = "Values",
              col = rainbow(length(categories)),
              border = "darkblue",
              space = 0.2)

# Add value labels on top of bars
text(x = bp, y = values + 2, labels = values, pos = 3, cex = 0.8)

# Optional: Save the plot as a PNG file
# png(filename = "barchart.png", width = 800, height = 600)
# bp <- barplot(values,
#               names.arg = categories,
#               main = "Random Data Bar Chart",
#               xlab = "Categories",
#               ylab = "Values",
#               col = rainbow(length(categories)),
#               border = "darkblue",
#               space = 0.2)
# text(x = bp, y = values + 2, labels = values, pos = 3, cex = 0.8)
# dev.off()