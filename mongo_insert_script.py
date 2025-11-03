#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This example assumes MongoDB is running locally on default port 27017.
    For a real application, you would need to adjust the connection string and
    provide proper database/collection names.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access a database (creates it if it doesn't exist)
        db = client['sample_database']
        
        # Access a collection (creates it if it doesn't exist)
        collection = db['sample_collection']
        
        # Create a sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_py_file():
    """Create a randomly named .py file with a simple content."""
    random_filename = generate_random_filename()
    
    file_content = f'''#!/usr/bin/env python3
\"\"\"
Random Python file generated on {__import__('datetime').datetime.now()}
\"\"\"

print("This is a randomly generated Python file: {random_filename}")

def sample_function():
    return "Hello from {random_filename}!"

if __name__ == "__main__":
    print(sample_function())
'''
    
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Random Python file created: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Inserting document using PyMongo...")
    inserted_id = insert_document()
    
    if inserted_id:
        print("\\nCreating a randomly named Python file...")
        random_file = create_random_py_file()
        print(f"Completed! Document inserted with ID: {inserted_id}")
        print(f"Random file created: {random_file}")
    else:
        print("Failed to insert document, but creating random file anyway...")
        random_file = create_random_py_file()
        print(f"Random file still created: {random_file}")