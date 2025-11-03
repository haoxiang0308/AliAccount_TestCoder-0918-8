import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host="localhost",          # Your PostgreSQL server host
            database="your_database",  # Your database name
            user="your_username",      # Your database username
            password="your_password",  # Your database password
            port="5432"               # Default PostgreSQL port
        )
        
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database. Version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection closed.")

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Connect to PostgreSQL
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Example: Execute a simple query
        cur.execute("SELECT current_database();")
        db_name = cur.fetchone()
        print(f"Current database: {db_name[0]}")
        
        # Close the connection
        close_connection(conn, cur)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script with a random name: {random_filename}")
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write to the randomly named file
    with open(f"/workspace/{random_filename}", 'w') as random_file:
        random_file.write(script_content)
    
    print(f"Script saved as: /workspace/{random_filename}")