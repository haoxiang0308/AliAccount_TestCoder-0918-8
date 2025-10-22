import pymongo
import random
import string

# Connect to MongoDB
try:
    client = pymongo.MongoClient('mongodb://localhost:27017/')
    
    # Create/access a database
    db = client['sample_db']
    
    # Create/access a collection
    collection = db['sample_collection']
    
    # Document to insert
    sample_document = {
        "name": "Sample User",
        "age": 28,
        "email": "sample@example.com",
        "created_at": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f'Document inserted with ID: {result.inserted_id}')
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f'Verified document: {inserted_doc}')
    
except pymongo.errors.ConnectionFailure:
    print('Could not connect to MongoDB. Please ensure MongoDB is running.')
except Exception as e:
    print(f'An error occurred: {e}')
