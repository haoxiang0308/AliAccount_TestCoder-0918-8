# Filtered DataFrame saved to Python file
import pandas as pd

# Filtered DataFrame:
filtered_data = [{'Name': 'Charlie', 'Age': 35, 'City': 'Chicago', 'Salary': 70000}]

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
