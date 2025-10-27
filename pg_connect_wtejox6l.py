import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - replace these with your actual database credentials
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        print("Successfully connected to PostgreSQL!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Example: Execute a simple query to get PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL Database version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as error:
        print(f"Error while connecting to PostgreSQL: {error}")
        return None, None

def close_connection(connection, cursor):
    """
    Close the database connection and cursor
    """
    if cursor:
        cursor.close()
    if connection:
        connection.close()
        print("PostgreSQL connection is closed")

def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Attempting to connect to PostgreSQL...")
    
    connection, cursor = connect_to_postgresql()
    
    if connection and cursor:
        # Perform database operations here
        # For example, you could execute queries, insert data, etc.
        pass
    
    # Close the connection
    close_connection(connection, cursor)

if __name__ == "__main__":
    main()