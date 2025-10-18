# Generated DataFrame filtering script
import pandas as pd

# Sample data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'], 'Age': [25, 30, 35, 28, 32, 27], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'], 'Salary': [50000, 60000, 70000, 55000, 65000, 58000]}
df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame:")
print(filtered_df)

# Additional filtering example
high_salary = df[df['Salary'] > 60000]
print("\nHigh Salary Employees (Salary > 60000):")
print(high_salary)
