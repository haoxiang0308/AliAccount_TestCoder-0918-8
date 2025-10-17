# Load CSV file and print summary statistics
# Usage: Rscript load_and_summarize.R <csv_file_path>

# Check if command line argument is provided
if (length(commandArgs(trailingOnly = TRUE)) < 1) {
  stop("Please provide a CSV file path as an argument")
}

# Get the CSV file path from command line arguments
csv_file <- commandArgs(trailingOnly = TRUE)[1]

# Load the CSV file
data <- read.csv(csv_file)

# Print basic summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print additional statistics
cat("\nDimensions of the dataset:\n")
print(dim(data))

cat("\nColumn names:\n")
print(names(data))

cat("\nData types of each column:\n")
print(sapply(data, class))