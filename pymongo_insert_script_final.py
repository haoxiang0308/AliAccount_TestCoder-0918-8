import pymongo
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_insert_script():
    """Create a Python script file with PyMongo insert code"""
    
    # Sample PyMongo insert code
    pymongo_code = '''import pymongo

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
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the PyMongo code to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(pymongo_code)
    
    print(f"PyMongo insert script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_pymongo_insert_script()
    print(f"Created file: {created_file}")
    
    # Verify the file was created
    if os.path.exists(created_file):
        print(f"File {created_file} exists and contains the PyMongo insert code")
    else:
        print("File creation failed")