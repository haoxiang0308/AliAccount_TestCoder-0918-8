#!/usr/bin/env python3
"""
Script to save the PyMongo insertion script to a randomly named .py file
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # PyMongo script content
    pymongo_script = '''#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_collection_name():
    """Generate a random collection name"""
    return 'collection_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def insert_document():
    # Connect to MongoDB (assuming it's running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access a database
    db = client['test_database']
    
    # Generate a random collection name
    collection_name = generate_random_collection_name()
    collection = db[collection_name]
    
    # Create a sample document to insert
    document = {
        'name': 'John Doe',
        'email': 'john.doe@example.com',
        'age': 30,
        'city': 'New York',
        'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=10)),
        'timestamp': '2023-01-01T00:00:00Z'
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Collection name: {collection_name}")
    print(f"Database name: {db.name}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    insert_document()
'''

    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(pymongo_script)
    
    print(f"PyMongo script saved to: {random_filename}")

if __name__ == "__main__":
    main()