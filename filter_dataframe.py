import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on certain conditions."""
    # Filter for people older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    # Create sample DataFrame
    df = create_sample_dataframe()
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(df)
    print("Filtered DataFrame (Age > 28 and Salary > 55000):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named Python file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data from filtered DataFrame\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert back to DataFrame\n")
        f.write("df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")

if __name__ == "__main__":
    main()