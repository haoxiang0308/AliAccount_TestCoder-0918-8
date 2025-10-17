# Filtered DataFrame saved to this file
import pandas as pd

filtered_data_dict = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 60000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 70000}, {'Name': 'Frank', 'Age': 35, 'City': 'Berlin', 'Salary': 65000}, {'Name': 'Grace', 'Age': 29, 'City': 'Madrid', 'Salary': 58000}, {'Name': 'Henry', 'Age': 53, 'City': 'Rome', 'Salary': 75000}]
filtered_data = pd.DataFrame(filtered_data_dict)
# You can access the filtered data using the 'filtered_data' variable
