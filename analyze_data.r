# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to specify the correct path to your CSV file
csv_file <- "data.csv"  # Change this to your actual CSV file path
data <- read.csv(csv_file)

# Print the first few rows of the dataset
cat("First 6 rows of the dataset:\n")
print(head(data))

# Print summary statistics
cat("\nSummary statistics:\n")
print(summary(data))

# Print structure of the dataset
cat("\nStructure of the dataset:\n")
str(data)

# Print dimensions of the dataset
cat("\nDimensions of the dataset (rows, columns):\n")
print(dim(data))