# Load CSV file and print summary statistics

# Load the CSV file
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Column names:")
print(names(data))

print("Data structure:")
str(data)

print("First few rows:")
head(data)