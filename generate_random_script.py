import mysql.connector
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_mysql_script(filename):
    """Create a Python script that executes a SELECT query on MySQL"""
    script_content = '''import mysql.connector

def execute_mysql_select():
    """
    Execute a SELECT query on MySQL database
    """
    try:
        # Connect to MySQL database
        # Note: Replace these connection parameters with your actual database credentials
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your username
            password='your_password'   # Replace with your password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your table
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()
'''
    
    with open(filename, 'w') as file:
        file.write(script_content)
    
    print(f"MySQL query script created successfully: {filename}")

if __name__ == "__main__":
    random_filename = generate_random_filename()
    create_mysql_script(random_filename)
    print(f"Created MySQL script with random filename: {random_filename}")