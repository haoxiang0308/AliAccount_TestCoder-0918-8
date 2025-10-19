#!/usr/bin/env python3
"""
PyMongo Document Insert Script
This script demonstrates inserting a document into MongoDB using PyMongo.
"""

from pymongo import MongoClient
import datetime
import random
import uuid

def insert_sample_document():
    """Inserts a sample document into MongoDB."""
    # Connect to MongoDB
    client = MongoClient('mongodb://localhost:27017/')
    
    # Access database and collection
    db = client['test_database']
    collection = db['test_collection']
    
    # Create a sample document with random data
    sample_doc = {
        'id': str(uuid.uuid4()),
        'name': f'User_{random.randint(1, 1000)}',
        'email': f'user{random.randint(1, 1000)}@example.com',
        'created_at': datetime.datetime.utcnow(),
        'status': random.choice(['active', 'inactive', 'pending']),
        'score': random.uniform(0, 100)
    }
    
    # Insert the document
    result = collection.insert_one(sample_doc)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    print(f"Document: {sample_doc}")
    
    # Close connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    print("Inserting document using PyMongo...")
    doc_id = insert_sample_document()
    print(f"Operation completed. Document ID: {doc_id}")