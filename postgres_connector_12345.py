import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnector:
    """
    A class to handle PostgreSQL connections using psycopg2
    """
    
    def __init__(self, host: str = "localhost", database: str = "postgres", 
                 user: str = "postgres", password: str = "", port: int = 5432):
        """
        Initialize the PostgreSQL connector with connection parameters
        
        Args:
            host: Database host address
            database: Name of the database
            user: Database user
            password: User password
            port: Database port
        """
        self.host = host
        self.database = database
        self.user = user
        self.password = password
        self.port = port
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish a connection to the PostgreSQL database
        
        Returns:
            bool: True if connection is successful, False otherwise
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        
        Args:
            query: SQL query to execute
            params: Optional parameters for the query
            
        Returns:
            List of tuples containing the query results
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None) -> bool:
        """
        Execute a non-SELECT command (INSERT, UPDATE, DELETE)
        
        Args:
            command: SQL command to execute
            params: Optional parameters for the command
            
        Returns:
            bool: True if command executed successfully, False otherwise
        """
        try:
            if params:
                self.cursor.execute(command, params)
            else:
                self.cursor.execute(command)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


def main():
    """
    Example usage of the PostgreSQL connector
    """
    # You can set these values via environment variables for security
    db_host = os.getenv('DB_HOST', 'localhost')
    db_name = os.getenv('DB_NAME', 'postgres')
    db_user = os.getenv('DB_USER', 'postgres')
    db_password = os.getenv('DB_PASSWORD', '')
    db_port = int(os.getenv('DB_PORT', 5432))
    
    # Create connector instance
    db = PostgreSQLConnector(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    # Connect to the database
    if db.connect():
        # Example query (uncomment to use)
        # results = db.execute_query("SELECT version();")
        # if results:
        #     print("Database version:", results[0][0])
        
        # Close the connection
        db.close_connection()


if __name__ == "__main__":
    main()