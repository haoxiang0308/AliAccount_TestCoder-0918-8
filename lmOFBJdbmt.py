import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if it exists
load_dotenv()

def connect_and_select():
    """
    Connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can set these as environment variables or hardcode them
        config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'your_database'),
            'user': os.getenv('DB_USER', 'your_username'),
            'password': os.getenv('DB_PASSWORD', 'your_password'),
            'port': int(os.getenv('DB_PORT', 3306))
        }
        
        print("Connecting to MySQL database...")
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            cursor = connection.cursor()
            
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("\nRecords:")
            for row in records:
                print(row)
                
            # Get column names
            column_names = [i[0] for i in cursor.description]
            print(f"\nColumn names: {column_names}")
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

def select_with_conditions(table_name, conditions=None):
    """
    Execute a SELECT query with optional WHERE conditions
    
    Args:
        table_name (str): Name of the table to query
        conditions (str, optional): WHERE conditions for the query
    """
    connection = None
    cursor = None
    
    try:
        config = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'your_database'),
            'user': os.getenv('DB_USER', 'your_username'),
            'password': os.getenv('DB_PASSWORD', 'your_password'),
            'port': int(os.getenv('DB_PORT', 3306))
        }
        
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            if conditions:
                query = f"SELECT * FROM {table_name} WHERE {conditions};"
            else:
                query = f"SELECT * FROM {table_name};"
                
            print(f"Executing query: {query}")
            cursor.execute(query)
            
            records = cursor.fetchall()
            column_names = [i[0] for i in cursor.description]
            
            print(f"\nResults from {table_name}:")
            print(f"Columns: {column_names}")
            print(f"Rows returned: {len(records)}")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()

if __name__ == "__main__":
    print("MySQL SELECT Query Script")
    print("="*30)
    
    # Example 1: Basic SELECT
    connect_and_select()
    
    # Example 2: SELECT with conditions (uncomment to use)
    # select_with_conditions("users", "age > 18")