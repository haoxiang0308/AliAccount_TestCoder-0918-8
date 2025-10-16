import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] == 1.0 else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_to_random_file():
    """Save this script to a randomly named .py file"""
    import os
    
    # Get the current script content
    script_content = '''import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or access a database
        db = client["sample_db"]
        
        # Create or access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "timestamp": pymongo.MongoClient().server_info()['localTime'] if client.admin.command('ping')['ok'] == 1.0 else None
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def save_to_random_file():
    """Save this script to a randomly named .py file"""
    import os
    
    # Get the current script content
    script_content = # This will be replaced with actual content
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    doc_id = insert_document()
    
    if doc_id:
        print("Document insertion successful!")
        # Save this script to a randomly named file
        save_to_random_file()
    else:
        print("Document insertion failed!")
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Inserting document into MongoDB...")
    doc_id = insert_document()
    
    if doc_id:
        print("Document insertion successful!")
        # Save this script to a randomly named file
        save_to_random_file()
    else:
        print("Document insertion failed!")