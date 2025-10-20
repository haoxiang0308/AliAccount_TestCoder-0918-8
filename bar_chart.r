# R script to create a bar chart
# Generate sample data
data <- data.frame(
  category = c("A", "B", "C", "D", "E"),
  values = c(23, 45, 56, 78, 32)
)

# Create bar chart
png("bar_chart.png", width = 800, height = 600)
barplot(data$values, 
        names.arg = data$category,
        main = "Sample Bar Chart",
        xlab = "Category",
        ylab = "Values",
        col = rainbow(length(data$category)))
dev.off()

# Print data summary
print("Bar chart saved as bar_chart.png")
print(data)