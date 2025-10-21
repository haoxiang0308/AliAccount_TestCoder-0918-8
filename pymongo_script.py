import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Sample PyMongo script to insert a document
def create_pymongo_insert_script():
    script_content = '''import pymongo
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
'''
    return script_content

# Generate a random filename
random_filename = generate_random_filename()

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(create_pymongo_insert_script())

print(f"PyMongo insert script saved to: {random_filename}")