import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Boston', 'Chicago'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: people older than 28 and living in New York or Chicago
filtered_df = df[(df['Age'] > 28) & (df['City'].isin(['New York', 'Chicago']))]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named Python file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to Python file\n")
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame:\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")
    f.write("\n# Convert to DataFrame\n")
    f.write("df_filtered = pd.DataFrame(filtered_data)\n")
    f.write("print('Filtered DataFrame:')\n")
    f.write("print(df_filtered)\n")

print(f"Original DataFrame:")
print(df)
print(f"\nFiltered DataFrame (Age > 28 and City in ['New York', 'Chicago']):")
print(filtered_df)
print(f"\nFiltered DataFrame saved to: {random_filename}")