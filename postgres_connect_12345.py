import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host address
        database: Database name
        user: Database user
        password: User password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Attempt to connect to PostgreSQL database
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

def main():
    # You can set these as environment variables for security
    db_host = os.getenv("DB_HOST", "localhost")
    db_name = os.getenv("DB_NAME", "postgres")
    db_user = os.getenv("DB_USER", "postgres")
    db_password = os.getenv("DB_PASSWORD", "")  # In production, never hardcode passwords
    db_port = os.getenv("DB_PORT", "5432")
    
    # Connect to the database
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if conn:
        try:
            # Create a cursor object
            cursor = conn.cursor()
            
            # Execute a simple query to test the connection
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL database version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            conn.close()
            print("Database connection closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()
    else:
        print("Failed to establish database connection.")

if __name__ == "__main__":
    main()