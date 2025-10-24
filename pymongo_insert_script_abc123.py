#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert"""
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    document = {
        "name": f"RandomUser_{random_id}",
        "age": random.randint(18, 80),
        "email": f"user_{random_id}@example.com",
        "created_at": "2023-01-01T00:00:00Z",
        "random_data": {
            "score": random.random() * 100,
            "tags": ["python", "pymongo", "mongodb", "random"]
        }
    }
    return document

def main():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/access database
        db = client['test_database']
        
        # Create/access collection
        collection = db['test_collection']
        
        # Generate and insert a random document
        document = generate_random_document()
        print(f"Inserting document: {document}")
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the document was inserted by finding it
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Verified document: {inserted_doc}")
        
        # Close the connection
        client.close()
        print("Connection closed.")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()