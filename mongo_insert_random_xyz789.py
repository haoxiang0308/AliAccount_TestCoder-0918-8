#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
This script connects to MongoDB and inserts a sample document
"""

from pymongo import MongoClient
import datetime

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access database
    db = client['sample_database']
    
    # Create/access collection
    collection = db['users']
    
    # Create a sample document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "date_registered": datetime.datetime.utcnow(),
        "preferences": {
            "newsletter": True,
            "notifications": False
        }
    }
    
    print("Inserting document:", sample_document)
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print("Document inserted with ID:", result.inserted_id)
    
    # Verify the insertion
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print("Verification - Found document:", inserted_doc)
    
    # Close the connection
    client.close()
    print("Connection closed.")

if __name__ == "__main__":
    insert_document()