#!/usr/bin/env python3
"""
PyMongo demonstration script.
This script shows how to use PyMongo to insert a document,
but includes a mock mode for demonstration without requiring MongoDB server.
"""

from pymongo import MongoClient
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document_demo():
    """
    Demonstrate PyMongo operations to insert a document.
    In a real application, you would connect to MongoDB and perform the insert.
    """
    try:
        # Create a sample document to insert
        document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': datetime.now().isoformat()
        }
        
        print("Sample document to insert:")
        print(document)
        
        # In a real scenario, you would connect to MongoDB like this:
        print("\nIn a real scenario, this would connect to MongoDB:")
        print("  client = MongoClient('mongodb://localhost:27017/')")
        print("  db = client['sample_database']")
        print("  collection = db['sample_collection']")
        print("  result = collection.insert_one(document)")
        
        # Generate a mock ID to simulate the insertion
        mock_id = ''.join(random.choices(string.ascii_lowercase + string.digits, k=24))
        print(f"\nDocument 'inserted' with mock ID: {mock_id}")
        
        return mock_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_py_file():
    """Create a randomly named .py file with a simple content."""
    random_filename = generate_random_filename()
    
    file_content = f'''#!/usr/bin/env python3
"""
Random Python file generated on {datetime.now()}
"""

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
    print("Demonstrating PyMongo operations...")
    inserted_id = insert_document_demo()
    
    if inserted_id:
        print("\nCreating a randomly named Python file...")
        random_file = create_random_py_file()
        print(f"Completed! Document 'inserted' with mock ID: {inserted_id}")
        print(f"Random file created: {random_file}")
    else:
        print("Failed to process document, but creating random file anyway...")
        random_file = create_random_py_file()
        print(f"Random file still created: {random_file}")