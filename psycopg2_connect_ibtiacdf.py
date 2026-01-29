#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
This script demonstrates how to connect to a PostgreSQL database.
"""

import psycopg2
from psycopg2 import sql, OperationalError


def create_connection(host="localhost", port=5432, database="your_database", 
                      user="your_username", password="your_password"):
    """
    Create a connection to the PostgreSQL database.
    
    Args:
        host: Database host address
        port: Database port (default: 5432)
        database: Database name
        user: Username for authentication
        password: Password for authentication
    
    Returns:
        psycopg2 connection object or None if connection fails
    """
    try:
        connection = psycopg2.connect(
            host=host,
            port=port,
            database=database,
            user=user,
            password=password
        )
        print(f"Successfully connected to PostgreSQL database: {database}")
        return connection
    except OperationalError as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None


def close_connection(connection):
    """
    Close the database connection.
    
    Args:
        connection: psycopg2 connection object
    """
    if connection:
        connection.close()
        print("Database connection closed.")


def execute_query(connection, query, params=None):
    """
    Execute a SQL query and return results.
    
    Args:
        connection: psycopg2 connection object
        query: SQL query string
        params: Optional parameters for the query
    
    Returns:
        Query results as a list of tuples
    """
    cursor = connection.cursor()
    try:
        cursor.execute(query, params)
        if cursor.description:
            results = cursor.fetchall()
            return results
        connection.commit()
        return []
    except Exception as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None
    finally:
        cursor.close()


# Example usage
if __name__ == "__main__":
    # Database connection parameters
    # Note: Replace with your actual database credentials
    CONNECTION_PARAMS = {
        "host": "localhost",
        "port": 5432,
        "database": "your_database",
        "user": "your_username",
        "password": "your_password"
    }
    
    # Create connection
    conn = create_connection(**CONNECTION_PARAMS)
    
    if conn:
        # Example query
        example_query = "SELECT version();"
        result = execute_query(conn, example_query)
        
        if result:
            print(f"PostgreSQL version: {result[0][0]}")
        
        # Close connection
        close_connection(conn)
