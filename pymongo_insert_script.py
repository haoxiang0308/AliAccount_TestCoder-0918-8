#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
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
    Note: This example assumes MongoDB is running locally.
    For a real application, you would use proper connection string and authentication.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running on localhost:27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['sample_database']
        
        # Create/access collection
        collection = db['sample_collection']
        
        # Document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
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


def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    import os
    import shutil
    
    random_filename = generate_random_filename()
    script_path = __file__
    
    # Copy the current script to the new random filename
    destination_path = os.path.join(os.getcwd(), random_filename)
    shutil.copy2(script_path, destination_path)
    
    print(f"Script saved to: {destination_path}")
    return destination_path


if __name__ == "__main__":
    # Insert a document first
    inserted_id = insert_document()
    
    if inserted_id:
        print("Document inserted successfully!")
    
    # Save this script to a randomly named file
    save_script_to_random_file()