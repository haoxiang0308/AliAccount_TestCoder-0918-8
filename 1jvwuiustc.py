# Filtered DataFrame
import pandas as pd

# Data after filtering (Age > 27)
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Frank', 'Age': 33, 'City': 'Berlin', 'Salary': 65000}, {'Name': 'Henry', 'Age': 31, 'City': 'Madrid', 'Salary': 68000}]

# Convert to DataFrame
df = pd.DataFrame(filtered_data)
print(df)
