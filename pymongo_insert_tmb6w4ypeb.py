import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assuming default localhost:27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or access database
db = client['sample_db']

# Create or access collection
collection = db['sample_collection']

# Document to insert
document = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'age': 30,
    'city': 'New York',
    'timestamp': '2023-01-01T00:00:00Z'
}

# Insert the document
result = collection.insert_one(document)

print(f'Document inserted with ID: {result.inserted_id}')

# Close the connection
client.close()
