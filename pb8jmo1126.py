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