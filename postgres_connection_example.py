import psycopg2
from psycopg2 import sql
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    This function demonstrates how to establish a connection to a PostgreSQL database
    """
    try:
        # Connection parameters - these should be updated with actual values
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),      # Database host
            'database': os.getenv('DB_NAME', 'your_db'),    # Database name
            'user': os.getenv('DB_USER', 'your_user'),      # Username
            'password': os.getenv('DB_PASSWORD', 'your_password'),  # Password
            'port': os.getenv('DB_PORT', '5432')            # Port number
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("Connection closed successfully.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

def create_connection_script():
    """Create a Python script file with PostgreSQL connection code."""
    
    script_content = '''
import psycopg2
import os

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these should be updated with actual values
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),      # Database host
            'database': os.getenv('DB_NAME', 'your_db'),    # Database name
            'user': os.getenv('DB_USER', 'your_user'),      # Username
            'password': os.getenv('DB_PASSWORD', 'your_password'),  # Password
            'port': os.getenv('DB_PORT', '5432')            # Port number
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("Connection closed successfully.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False

if __name__ == "__main__":
    connect_to_postgres()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    filepath = f"/workspace/{random_filename}"
    
    # Write the script to the randomly named file
    with open(filepath, 'w') as file:
        file.write(script_content.strip())
    
    print(f"PostgreSQL connection script saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    # Run the connection test
    connect_to_postgres()
    
    # Create the randomly named file
    filepath = create_connection_script()
    print(f"Created randomly named file: {filepath}")