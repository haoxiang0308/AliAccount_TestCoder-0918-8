import pandas as pd
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}{extension}"

def filter_and_save():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 33, 27, 31],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 65000, 52000, 68000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame - for example, people older than 27
    filtered_df = df[df['Age'] > 27]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data after filtering (Age > 27)\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df = pd.DataFrame(filtered_data)\n")
        f.write("print(df)\n")
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    print(f"Filtered data:\n{filtered_df}")
    
    return random_filename

if __name__ == "__main__":
    filter_and_save()