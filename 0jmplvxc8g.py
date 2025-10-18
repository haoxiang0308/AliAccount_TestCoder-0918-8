import pymongo
from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assuming it's running locally)
try:
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/get database
    db = client['test_database']
    
    # Create/get collection
    collection = db['test_collection']
    
    # Create a random document to insert
    random_doc = {
        'name': ''.join(random.choices(string.ascii_letters, k=10)),
        'value': random.randint(1, 100),
        'description': 'This is a randomly generated document',
        'timestamp': str(pd.Timestamp.now()) if 'pd' in globals() else 'N/A'
    }
    
    # Insert the document
    result = collection.insert_one(random_doc)
    
    print(f'Document inserted with ID: {result.inserted_id}')
    print(f'Inserted document: {random_doc}')
    
    # Close the connection
    client.close()
    
except Exception as e:
    print(f'Error connecting to MongoDB: {e}')
    print('Note: Make sure MongoDB is running on your system')

# If pandas is available, add timestamp
try:
    import pandas as pd
    random_doc['timestamp'] = pd.Timestamp.now()
except ImportError:
    pass
