import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or connect to a database
db = client['sample_database']

# Create or connect to a collection
collection = db['sample_collection']

# Document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "timestamp": "2023-01-01T00:00:00Z"
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
found_doc = collection.find_one({"_id": result.inserted_id})
print(f"Inserted document: {found_doc}")

# Close the connection
client.close()
