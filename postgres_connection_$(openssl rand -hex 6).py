import psycopg2
from psycopg2 import sql
import sys
import os

def connect_to_postgres():
    """
    Function to connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These can be modified based on your PostgreSQL setup
        connection_params = {
            'host': os.getenv('DB_HOST', 'localhost'),  # Use environment variable or default
            'database': os.getenv('DB_NAME', 'postgres'),  # Use environment variable or default
            'user': os.getenv('DB_USER', 'postgres'),  # Use environment variable or default
            'password': os.getenv('DB_PASSWORD', ''),  # Use environment variable or default
            'port': os.getenv('DB_PORT', '5432')  # Use environment variable or default
        }
        
        print("Attempting to connect to PostgreSQL...")
        
        # Establish connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL! Database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"Unexpected error occurred: {e}")
        return False

def execute_query(connection, query):
    """
    Function to execute a query on the PostgreSQL database
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        result = cursor.fetchall()
        return result
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        return None

if __name__ == "__main__":
    # Connect to PostgreSQL
    success = connect_to_postgres()
    
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
        sys.exit(1)