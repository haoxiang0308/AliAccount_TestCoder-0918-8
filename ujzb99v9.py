#!/usr/bin/env python3
"""
Script to connect to PostgreSQL using psycopg2.
"""

import psycopg2
from psycopg2 import Error


def connect_to_postgres():
    """
    Connect to a PostgreSQL database and perform basic operations.
    
    Returns:
        tuple: (connection object, cursor object) if successful, (None, None) otherwise
    """
    connection = None
    cursor = None
    
    try:
        # Establish connection to PostgreSQL
        print("Attempting to connect to PostgreSQL...")
        
        connection = psycopg2.connect(
            host="localhost",          # Database server address
            database="your_database",  # Name of the database
            user="your_username",      # Database username
            password="your_password"   # Database password
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Print PostgreSQL version
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL! Database version: {db_version[0]}")
        
        return connection, cursor
        
    except Error as e:
        print(f"Error while connecting to PostgreSQL: {e}")
        return None, None


def close_connection(connection, cursor):
    """
    Close the database connection and cursor.
    
    Args:
        connection: The PostgreSQL connection object
        cursor: The PostgreSQL cursor object
    """
    if cursor:
        cursor.close()
        print("Cursor closed.")
    
    if connection:
        connection.close()
        print("PostgreSQL connection closed.")


if __name__ == "__main__":
    # Attempt to connect
    conn, cur = connect_to_postgres()
    
    if conn and cur:
        # Example query - you can modify this as needed
        print("\nExecuting example query...")
        cur.execute("SELECT current_user;")
        result = cur.fetchone()
        print(f"Current user: {result[0]}")
        
        # Don't forget to close the connection when done
        close_connection(conn, cur)
    else:
        print("Failed to establish connection. Please check your credentials and database availability.")
