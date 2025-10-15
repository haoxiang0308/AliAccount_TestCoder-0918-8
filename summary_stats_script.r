# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv('your_file.csv')

# Print the first few rows of the data frame
print('First 6 rows:')
print(head(data))

# Print summary statistics for each column
print('Summary statistics:')
print(summary(data))

# Print the structure of the data frame
print('Data structure:')
print(str(data))