import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Filter for people older than 28 and with salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def save_filtered_dataframe_to_file(filtered_df, filename):
    """Save the filtered DataFrame to a Python file."""
    with open(filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n\n")
        f.write("# Create DataFrame from the saved data\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n\n")
        f.write("# Display the filtered DataFrame\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df_filtered)\n")

def main():
    print("Creating sample DataFrame...")
    original_df = create_sample_dataframe()
    print("Original DataFrame:")
    print(original_df)
    print()
    
    print("Filtering DataFrame (Age > 28 AND Salary > 55000)...")
    filtered_df = filter_dataframe(original_df)
    print("Filtered DataFrame:")
    print(filtered_df)
    print()
    
    print("Generating random filename...")
    random_filename = generate_random_filename()
    print(f"Random filename: {random_filename}")
    
    print("Saving filtered DataFrame to randomly named Python file...")
    save_filtered_dataframe_to_file(filtered_df, random_filename)
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    print(f"File exists: {os.path.exists(random_filename)}")
    
    # Show the content of the created file
    print("\nContent of the created file:")
    print("-" * 40)
    with open(random_filename, 'r') as f:
        print(f.read())

if __name__ == "__main__":
    main()