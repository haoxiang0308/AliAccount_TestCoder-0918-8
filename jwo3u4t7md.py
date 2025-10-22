import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create or access a database
db = client["sample_database"]

# Create or access a collection
collection = db["sample_collection"]

# Sample document to insert
sample_document = {
    "name": "John Doe",
    "age": 30,
    "email": "john.doe@example.com",
    "city": "New York",
    "timestamp": pymongo.datetime.datetime.utcnow()
}

# Insert the document
result = collection.insert_one(sample_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
