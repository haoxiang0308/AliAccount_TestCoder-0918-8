# Filtered DataFrame saved to this file

import pandas as pd

filtered_data =       Name  Age    City  Salary
# 1      Bob   30  London   60000
# 2  Charlie   35   Paris   70000
# 5    Frank   40  Berlin   80000
# 6    Grace   33  Madrid   65000

# Actual DataFrame object:
filtered_df = pd.DataFrame([{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Madrid', 'Salary': 65000}])
