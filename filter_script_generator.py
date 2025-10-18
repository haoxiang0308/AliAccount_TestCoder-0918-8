import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content to save
script_content = f'''# Generated DataFrame filtering script
import pandas as pd

# Sample data
data = {data}
df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame:")
print(filtered_df)

# Additional filtering example
high_salary = df[df['Salary'] > 60000]
print("\\nHigh Salary Employees (Salary > 60000):")
print(high_salary)
'''

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script saved to {random_filename}")
print("Filtered DataFrame:")
print(filtered_df)