import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these would typically come from environment variables or config
        connection_params = {
            'host': 'localhost',      # Database host
            'database': 'your_database_name',  # Database name
            'user': 'your_username',           # Database user
            'password': 'your_password',       # Database password
            'port': '5432'                     # Port number (default is 5432)
        }
        
        # Establish the connection
        connection = psycopg2.connect(**connection_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return False
    except Exception as e:
        print(f"Unexpected error occurred: {e}")
        return False

def connect_to_postgres_with_error_handling():
    """
    Connect to PostgreSQL with better error handling
    """
    connection = None
    cursor = None
    
    try:
        # Connection parameters
        connection_params = {
            'host': 'localhost',
            'database': 'your_database_name',
            'user': 'your_username',
            'password': 'your_password',
            'port': '5432'
        }
        
        print("Attempting to connect to PostgreSQL...")
        connection = psycopg2.connect(**connection_params)
        print("Connection established successfully!")
        
        cursor = connection.cursor()
        
        # Test query
        cursor.execute("SELECT current_database(), current_user, version();")
        record = cursor.fetchone()
        print(f"You are connected to database: {record[0]}")
        print(f"As user: {record[1]}")
        print(f"PostgreSQL version: {record[2]}")
        
        return connection, cursor
        
    except psycopg2.OperationalError as e:
        print(f"Operational error (likely connection-related): {e}")
        return None, None
    except psycopg2.Error as e:
        print(f"PostgreSQL error: {e}")
        return None, None
    except Exception as e:
        print(f"Unexpected error: {e}")
        return None, None

if __name__ == "__main__":
    print("PostgreSQL Connection Test")
    print("=" * 30)
    
    # Basic connection test
    connect_to_postgres()
    
    print("\n" + "=" * 30)
    print("Advanced connection test:")
    
    # Advanced connection with proper resource management
    conn, cur = connect_to_postgres_with_error_handling()
    
    if conn:
        # Close resources if connection was successful
        if cur:
            cur.close()
        conn.close()
        print("\nConnection closed successfully.")
    else:
        print("\nConnection failed.")