# R script to load a CSV file and print summary statistics

# Load CSV file (assuming the file path will be provided)
# You can modify the file path as needed
csv_file <- "data.csv"  # Change this to your CSV file path

# Load the data
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print dimensions of the data
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print column names
print("Column Names:")
print(colnames(data))

# If the dataset is numeric, calculate additional statistics
if(is.numeric(data)) {
  print("Additional Statistics:")
  print(paste("Mean:", mean(data, na.rm = TRUE)))
  print(paste("Standard Deviation:", sd(data, na.rm = TRUE)))
  print(paste("Variance:", var(data, na.rm = TRUE)))
} else {
  # For non-numeric data, print summaries for numeric columns only
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    numeric_data <- data[numeric_cols]
    print("Summary for Numeric Columns:")
    print(sapply(numeric_data, function(x) c(
      Mean = mean(x, na.rm = TRUE),
      SD = sd(x, na.rm = TRUE),
      Min = min(x, na.rm = TRUE),
      Max = max(x, na.rm = TRUE)
    )))
  }
}