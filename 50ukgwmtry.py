#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert"""
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    document = {
        "name": f"Document_{random_id}",
        "value": random.randint(1, 1000),
        "description": f"This is a randomly generated document with ID: {random_id}",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    return document

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['test_database']
        
        # Create/access collection
        collection = db['test_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system")

if __name__ == "__main__":
    main()