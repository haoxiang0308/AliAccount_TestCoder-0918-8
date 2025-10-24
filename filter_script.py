import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Save the filtered DataFrame to a randomly named .py file
random_filename = generate_random_filename()

# Content to save to the random file
file_content = f'''# This is a randomly generated file
import pandas as pd

# Filtered DataFrame saved as a dictionary
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from randomly named file:")
print(df_filtered)
'''

with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"\nFiltered DataFrame has been saved to: {random_filename}")