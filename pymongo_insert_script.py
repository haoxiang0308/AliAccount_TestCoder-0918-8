import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Sample PyMongo script that inserts a document
def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or connect to a database
    db = client["sample_db"]
    
    # Create or connect to a collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-10-16"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

# Generate random filename
random_filename = generate_random_filename()
print(f"Saving script to: {random_filename}")

# Save this script to the randomly named file
script_content = '''import pymongo
import random
import string

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create or connect to a database
    db = client["sample_db"]
    
    # Create or connect to a collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-10-16"
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    insert_document()
'''

# Write the script content to the randomly generated filename
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Script saved successfully to {random_filename}")

if __name__ == "__main__":
    insert_document()