import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"postgres_connection_{random_name}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Database user
        password (str): Database password
        port (int): Database port (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None

def main():
    # Database connection parameters - replace with your actual values
    DB_HOST = "localhost"  # or your database host
    DB_NAME = "your_database_name"
    DB_USER = "your_username"
    DB_PASSWORD = "your_password"
    DB_PORT = 5432  # default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    if conn:
        # Perform database operations here
        # For example, create a table, insert data, etc.
        
        # Close the connection when done
        conn.close()
        print("PostgreSQL connection closed.")

if __name__ == "__main__":
    main()