# Filtered DataFrame saved to this file

import pandas as pd

# Data from filtered DataFrame
filtered_data = {'Name': ['Bob', 'Charlie', 'Eve', 'Grace'], 'Age': [30, 35, 32, 31], 'City': ['London', 'Paris', 'Sydney', 'Madrid'], 'Salary': [60000, 70000, 65000, 62000]}

# Create DataFrame from the saved data
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
