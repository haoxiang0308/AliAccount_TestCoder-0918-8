# R script to create a bar chart

# Create sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(25, 35, 30, 45, 20)

# Create the bar chart
barplot(values, 
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales (in thousands)",
        col = "steelblue",
        border = "black")

# Optional: Save the plot to a file
# png("bar_chart_output.png", width = 800, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales (in thousands)",
#         col = "steelblue",
#         border = "black")
# dev.off()
