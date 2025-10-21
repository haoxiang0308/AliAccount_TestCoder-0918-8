import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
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
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """
    Test the PostgreSQL connection with sample data
    """
    # Sample connection parameters (these would need to be updated with actual values)
    host = "localhost"  # or your PostgreSQL server address
    database = "your_database_name"
    user = "your_username"
    password = "your_password"
    port = 5432  # default PostgreSQL port
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        # Create a cursor object
        cursor = conn.cursor()
        
        # Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish connection.")

if __name__ == "__main__":
    test_connection()